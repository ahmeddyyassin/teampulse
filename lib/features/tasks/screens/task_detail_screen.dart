import 'package:material_ui/material_ui.dart';

/// Work area C (see ARCHITECTURE.md section 9).
///
/// One task: details, status and deadline, with the actions the user may
/// take (start, submit proof, edit, reopen).
// TODO: Implement. Placeholder only.
class TaskDetailScreen extends StatelessWidget {
  const TaskDetailScreen({super.key, required this.taskId});

  final String taskId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task')),
      body: Center(
        child: Text('Task $taskId\n(coming soon)', textAlign: TextAlign.center),
      ),
    );
  }
}
