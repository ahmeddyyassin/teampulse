import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/models/project_member.dart';
import '../../../core/models/task.dart';

/// Work area F (see ARCHITECTURE.md section 6 and 9).
///
/// Asks the `ai-task-distributor` Edge Function for suggestions, and assigns
/// the ones the leader approved. The AI key lives only on the server; the
/// AI never writes to the database.
class AiDistributorRepository {
  AiDistributorRepository(this._client);

  final SupabaseClient _client;

  static const functionName = 'ai-task-distributor';

  Future<List<ProjectMember>> fetchMembers(String projectId) async {
    final rows = await _client
        .from('project_members')
        .select('*, profiles(*)')
        .eq('project_id', projectId)
        .order('joined_at');
    return rows.map(ProjectMember.fromJson).toList();
  }

  /// The suggestions, and a message from the server when there are none.
  Future<(List<AssignmentSuggestion>, String?)> suggest(
    String projectId,
  ) async {
    final response = await _client.functions.invoke(
      functionName,
      body: {'project_id': projectId},
    );
    final data = response.data as Map<String, dynamic>;
    final list = (data['suggestions'] as List? ?? [])
        .map((row) => AssignmentSuggestion.fromJson(row as Map<String, dynamic>))
        .toList();
    return (list, data['message'] as String?);
  }

  /// Assigns a task with a normal update, like assigning by hand. Only
  /// changes tasks that are still unassigned; false means someone assigned
  /// it in the meantime.
  Future<bool> assign({required String taskId, required String userId}) async {
    final rows = await _client
        .from('tasks')
        .update({'assignee_id': userId})
        .eq('id', taskId)
        .isFilter('assignee_id', null)
        .select('id');
    return rows.isNotEmpty;
  }
}

/// One suggestion from the AI, checked by the server.
class AssignmentSuggestion {
  const AssignmentSuggestion({
    required this.taskId,
    required this.taskTitle,
    required this.priority,
    required this.dueDate,
    required this.userId,
    required this.memberName,
    required this.reason,
  });

  final String taskId;
  final String taskTitle;
  final TaskPriority priority;
  final DateTime dueDate;
  final String userId;
  final String memberName;
  final String reason;

  factory AssignmentSuggestion.fromJson(Map<String, dynamic> json) {
    return AssignmentSuggestion(
      taskId: json['task_id'] as String,
      taskTitle: json['task_title'] as String,
      priority: TaskPriority.fromDb(json['priority'] as String),
      dueDate: DateTime.parse(json['due_date'] as String),
      userId: json['user_id'] as String,
      memberName: json['member_name'] as String,
      reason: json['reason'] as String? ?? '',
    );
  }
}
