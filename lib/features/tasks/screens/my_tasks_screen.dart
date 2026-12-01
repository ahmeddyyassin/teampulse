import 'package:material_ui/material_ui.dart';

/// Work area C (see ARCHITECTURE.md section 9).
///
/// The My Tasks tab: tasks assigned to the user, sorted by deadline.
/// When it loads, it calls `NotificationService.rescheduleAll`.
// TODO: Implement. Placeholder only.
class MyTasksScreen extends StatelessWidget {
  const MyTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My tasks')),
      body: const Center(child: Text('My tasks (coming soon)')),
    );
  }
}
