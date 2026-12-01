# TeamPulse

A university project management app built by a team of six with **Flutter** and **Supabase**.

**Goal:** a simple, working MVP that covers every assessment requirement. It doesn't need to be production-grade.

**Features:** accounts, projects and teams, task assignment, progress tracking, proof of work (camera and GPS), Google Maps, group chat, deadline notifications, an **AI Task Distributor** (suggests who should do each task; the leader approves before anything is assigned), responsive UI, and light and dark mode.

---

## First-time setup

You need:
- Flutter 3.50 or later
- Android Studio, with an emulator that includes **Google Play** (needed for maps) and the **Android SDK Platform 37** (SDK Manager)
- Git

You **don't** need Docker or the Supabase CLI. Everyone develops against the shared TeamPulse cloud project. Only the database owner works on the database (see "Database" below).

1. **Get the code**
   ```
   git clone https://github.com/ahmeddyyassin/teampulse.git
   cd teampulse
   flutter pub get
   ```
2. **Add the Supabase settings**
   - Copy `env.example.json` to a new file called `env.json` in the same folder.
   - Fill in `SUPABASE_PUBLISHABLE_KEY`: in the Supabase dashboard, open **Project Settings → API Keys** and copy the **publishable** key.
   - `env.json` is git-ignored. The publishable key is meant to be public, but still don't post it publicly.
3. **Optional: add the Google Maps key** (only needed if you work on maps). Add this line to `android/local.properties`, which is git-ignored:
   ```
   MAPS_API_KEY=the_key_shared_privately_by_the_team
   ```
   Without it, maps show blank and everything else works.

## Run and check

```
flutter run --dart-define-from-file=env.json
flutter analyze
flutter test
```

If you start the app without `env.json`, it shows a message explaining what's missing.

**What you'll see now:** the app opens on a placeholder **Log in** screen. The shared foundation is finished, but no feature is built yet, so you can't log in until work area A builds the Log in screen.

## Project status

| Item | Status |
|---|---|
| Database (cloud project) | Finished and deployed |
| Shared foundation (`lib/core/`, `app.dart`, `main.dart`) | Finished: models, services, theme, widgets, router, placeholder screens |
| Feature screens (work areas A–F) | Not started |
| **AI Task Distributor** (mandatory, 15 marks) | Designed (ARCHITECTURE.md section 6), not built. The AI provider is still to choose. |
| S5: turn off "Confirm email" in Supabase | Done (1 December 2026) |
| S7: protect the `main` branch on GitHub | Done (1 December 2026) |
| S8: assign the six work areas | Pending: needed before feature work starts |

## Using the shared code in your feature

- **Models:** `lib/core/models/`. Read rows with `Task.fromJson(row)`. Write with `Task.insertJson(...)` / `Task.updateJson(...)`; they only send the columns you're allowed to change.
- **Services:** `context.read<SupabaseService>().client` for the database, plus `StorageService`, `LocationService` and `NotificationService` (ARCHITECTURE.md section 6).
- **Open another screen:** `context.push(AppRoutes.taskDetail(id))`. Never type a path.
- **Shared widgets:** `LoadingView`, `ErrorView`, `EmptyView`, `AppButton`, `AppTextField`, `UserAvatar`, `StatusChip`, `DeadlineBadge` in `lib/core/widgets/`.
- **Forms and dates:** `Validators` and `DateFormatter` in `lib/core/utils/`.
- **Tests:** need a logged-in user? Use `FakeAuth` from `test/helpers/fake_auth.dart`. Never put real accounts or passwords in tests.

---

## Team rules

1. **Follow the architecture** in `ARCHITECTURE.md`: feature folders, Provider for state, go_router for navigation.
2. **Work only in your own area.** Your feature lives in `lib/features/<your_feature>/`.
3. **Shared files need team approval before you change them:**
   - everything in `lib/core/`
   - `lib/app.dart` and `lib/main.dart`
   - `pubspec.yaml`
   - everything in `android/`
   - everything in `supabase/`
4. **Never commit secrets:** no keys, passwords or tokens in code or in git. Use `env.json` and `android/local.properties`.
5. **Import Material from `package:material_ui/material_ui.dart`,** not `package:flutter/material.dart`, which is deprecated in Flutter 3.50. Tutorials and AI tools often produce the old import, so fix it when you see it.
6. **Keep the code simple and readable.** If an AI tool writes code for you, make sure you understand it before committing.
7. **Only build what's required.** Ask the team before adding packages, features or big changes.
8. **Test before every commit.** Run the app on the emulator, then `flutter analyze` and `flutter test`.

## Git workflow

1. Always start from an up-to-date `main`:
   ```
   git switch main
   git pull
   git switch -c feature/<short-name>
   ```
2. Commit small steps with clear messages, then push your branch: `git push -u origin feature/<short-name>`.
3. Open a **pull request** into `main` on GitHub. Another team member reviews it before it's merged.
4. **Never push directly to `main`.** GitHub enforces this: `main` is protected, so every change needs a pull request with **one approval from someone other than its author**, and `main` can't be force-pushed or deleted.

---

## Database (Supabase)

- **It's already finished and deployed:** tables, Row Level Security, functions, photo storage and realtime chat. Just use it from the app.
- **The database protects the data,** not the app. The app should hide buttons a user can't use, but even if a button is visible by mistake, the database still refuses actions that aren't allowed. For example, a task's status can only change through the workflow functions (`start_task`, `submit_proof`, `review_proof`), never with a direct update.
- **Need a database change?** Ask the database owner. Changes are made only through migration files in `supabase/migrations/`, never by clicking in the Supabase dashboard.
- **Test accounts:** there are no shared test accounts in the cloud. Register your own from the app once work area A has built the Register screen. Email confirmation is off in the cloud project, so you're logged in straight after registering.
- Automatic deletion of old proof photos is **paused** for the MVP.

## Documentation

| File | Read it when you need |
|---|---|
| `README.md` | Setup, team rules and workflow (this page) |
| `ARCHITECTURE.md` | The app structure, the work areas, how features fit together |
| `DATABASE_DESIGN.md` | The tables, the functions the app calls, and the permission rules |
| `DATABASE_VALIDATION.md` | Test results and the deployment record |
| `DATABASE_REVIEW.md` | The history of the database review and its decisions |
