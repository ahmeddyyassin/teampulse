// =============================================================================
// Edge Function: ai-task-distributor (ARCHITECTURE.md section 6)
//
// Suggests who should do each unassigned task of a project. It NEVER assigns
// anything: the app shows the suggestions and the leader approves them, and
// the app then assigns with a normal task update.
//
// Steps:
//   1. Read the caller's login from the Authorization header. Every query
//      below runs with the caller's own permissions (Row Level Security).
//   2. Refuse unless the caller is a leader of the project.
//   3. Read the unassigned to-do tasks and each member's current workload.
//   4. Send the AI only what it needs, with members as "Member 1", "Member 2"
//      (never names, emails or chat messages).
//   5. Check every suggestion (real task, real member) and drop the rest.
//   6. Return the suggestions with real ids and names added on the server.
//
// Secrets come from the environment, never from this file:
//   GEMINI_API_KEY   set by the database owner:  supabase secrets set GEMINI_API_KEY=...
//   GEMINI_MODEL     optional, defaults to "gemini-flash-latest"
//   SUPABASE_URL, SUPABASE_ANON_KEY   provided automatically by Supabase
//
// Deploy (database owner only, after review):
//   supabase functions deploy ai-task-distributor
// =============================================================================

import { createClient } from "npm:@supabase/supabase-js@2.49.4";

const AI_TIMEOUT_MS = 20_000;
const MAX_TASKS = 50; // one request per button press stays small and cheap

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
};

function reply(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

type OpenTask = { title: string; priority: string; due_date: string };

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  if (req.method !== "POST") return reply({ error: "Use POST." }, 405);

  const authorization = req.headers.get("Authorization");
  if (!authorization) return reply({ error: "Please log in." }, 401);

  let projectId = "";
  try {
    projectId = String((await req.json()).project_id ?? "");
  } catch {
    // handled below
  }
  if (!UUID.test(projectId)) return reply({ error: "Unknown project." }, 400);

  // 1. A client that acts as the caller, so RLS applies to every read.
  const supabase = createClient(
    Deno.env.get("SUPABASE_URL")!,
    Deno.env.get("SUPABASE_ANON_KEY") ?? Deno.env.get("SUPABASE_PUBLISHABLE_KEY")!,
    { global: { headers: { Authorization: authorization } } },
  );
  const { data: userData, error: userError } = await supabase.auth.getUser(
    authorization.replace(/^Bearer\s+/i, ""),
  );
  if (userError || !userData.user) return reply({ error: "Please log in again." }, 401);
  const userId = userData.user.id;

  // 2. Leaders only.
  const { data: me } = await supabase
    .from("project_members")
    .select("role")
    .eq("project_id", projectId)
    .eq("user_id", userId)
    .maybeSingle();
  if (me?.role !== "leader") {
    return reply({ error: "Only project leaders can ask for suggestions." }, 403);
  }

  // 3. The data, read with the leader's permissions.
  const [tasksResult, membersResult, workResult] = await Promise.all([
    supabase
      .from("tasks")
      .select("id, title, priority, due_date")
      .eq("project_id", projectId)
      .eq("status", "todo")
      .is("assignee_id", null)
      .order("due_date")
      .limit(MAX_TASKS),
    supabase
      .from("project_members")
      .select("user_id, profiles(full_name)")
      .eq("project_id", projectId)
      .order("joined_at"),
    supabase
      .from("tasks")
      .select("assignee_id, title, priority, due_date")
      .eq("project_id", projectId)
      .neq("status", "done")
      .not("assignee_id", "is", null),
  ]);
  if (tasksResult.error || membersResult.error || workResult.error) {
    console.error(tasksResult.error ?? membersResult.error ?? workResult.error);
    return reply({ error: "Couldn't read the project's tasks." }, 500);
  }

  const tasks = tasksResult.data ?? [];
  const members = membersResult.data ?? [];
  if (tasks.length === 0) {
    return reply({ suggestions: [], message: "There are no unassigned to-do tasks." });
  }

  // 4. Anonymous labels. Only this function knows who "Member 2" is.
  const memberByLabel = new Map<string, { userId: string; name: string }>();
  const workload = members.map((m, i) => {
    const label = `Member ${i + 1}`;
    // deno-lint-ignore no-explicit-any
    const profile = (m as any).profiles as { full_name?: string } | null;
    memberByLabel.set(label, { userId: m.user_id, name: profile?.full_name ?? "Member" });
    const open = (workResult.data ?? []).filter((t) => t.assignee_id === m.user_id) as OpenTask[];
    return {
      member: label,
      open_tasks: open.length,
      high_priority_open_tasks: open.filter((t) => t.priority === "high").length,
      nearest_deadline: open.map((t) => t.due_date).sort()[0] ?? null,
    };
  });
  const taskByLabel = new Map<string, (typeof tasks)[number]>();
  const taskList = tasks.map((t, i) => {
    const label = `T${i + 1}`;
    taskByLabel.set(label, t);
    return { task: label, title: t.title, priority: t.priority, deadline: t.due_date };
  });

  const apiKey = Deno.env.get("GEMINI_API_KEY");
  if (!apiKey) {
    return reply({ error: "The AI isn't set up yet. Assign tasks by hand for now." }, 503);
  }
  const model = Deno.env.get("GEMINI_MODEL") ?? "gemini-flash-latest";

  const prompt = [
    "You help a student team leader share out tasks fairly.",
    "Suggest one member for every task in TASKS.",
    "Rules: balance the workload; give urgent (soon deadline) and high-priority tasks",
    "to members with fewer open tasks and fewer high-priority tasks; don't give one",
    "member everything. Use only the member labels and task labels given.",
    'Answer with JSON only: {"suggestions":[{"task":"T1","member":"Member 2","reason":"..."}]}',
    "Each reason is one short sentence (at most 20 words) a student would understand.",
    `Today: ${new Date().toISOString()}`,
    `MEMBERS: ${JSON.stringify(workload)}`,
    `TASKS: ${JSON.stringify(taskList)}`,
  ].join("\n");

  // 5. Ask the AI, with a time limit.
  let raw: unknown;
  try {
    const response = await fetch(
      `https://generativelanguage.googleapis.com/v1beta/models/${model}:generateContent`,
      {
        method: "POST",
        headers: { "Content-Type": "application/json", "x-goog-api-key": apiKey },
        body: JSON.stringify({
          contents: [{ role: "user", parts: [{ text: prompt }] }],
          generationConfig: { responseMimeType: "application/json", temperature: 0.2 },
        }),
        signal: AbortSignal.timeout(AI_TIMEOUT_MS),
      },
    );
    if (!response.ok) {
      console.error("AI request failed", response.status, await response.text());
      return reply({ error: "The AI is unavailable right now. Try again, or assign tasks by hand." }, 502);
    }
    const body = await response.json();
    const text = body?.candidates?.[0]?.content?.parts?.[0]?.text ?? "";
    raw = JSON.parse(text);
  } catch (error) {
    console.error("AI request error", error);
    return reply({ error: "The AI is unavailable right now. Try again, or assign tasks by hand." }, 502);
  }

  // 6. Keep only valid suggestions, at most one per task.
  // deno-lint-ignore no-explicit-any
  const items: any[] = Array.isArray((raw as any)?.suggestions) ? (raw as any).suggestions : [];
  const seen = new Set<string>();
  const suggestions = [];
  for (const item of items) {
    const task = taskByLabel.get(String(item?.task ?? ""));
    const member = memberByLabel.get(String(item?.member ?? ""));
    if (!task || !member || seen.has(task.id)) continue;
    seen.add(task.id);
    suggestions.push({
      task_id: task.id,
      task_title: task.title,
      priority: task.priority,
      due_date: task.due_date,
      user_id: member.userId,
      member_name: member.name,
      reason: String(item?.reason ?? "").slice(0, 200),
    });
  }

  if (suggestions.length === 0) {
    return reply({
      suggestions: [],
      message: "The AI gave no usable suggestions. Assign tasks by hand, or try again.",
    });
  }
  return reply({ suggestions });
});
