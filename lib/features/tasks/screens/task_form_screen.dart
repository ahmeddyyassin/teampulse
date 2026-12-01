import 'package:material_ui/material_ui.dart';

/// Work area C (see ARCHITECTURE.md section 9).
///
/// Create or edit a task (leaders): title, description, assignee, priority
/// and deadline.
/// - New task: opened with [projectId].
/// - Edit task: opened with [taskId].
// TODO: Implement. Placeholder only.
class TaskFormScreen extends StatelessWidget {
  const TaskFormScreen({super.key, this.projectId, this.taskId});

  final String? projectId;
  final String? taskId;

  bool get isEditing => taskId != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit task' : 'New task')),
      body: Center(
        child: Text(
          isEditing
              ? 'Edit task $taskId\n(coming soon)'
              : 'New task in project $projectId\n(coming soon)',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
