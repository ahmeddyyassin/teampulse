import 'package:material_ui/material_ui.dart';

/// Work area B (see ARCHITECTURE.md section 9).
///
/// The Projects tab: the user's projects with their progress, and a button
/// to create a new project.
// TODO: Implement. Placeholder only.
class ProjectListScreen extends StatelessWidget {
  const ProjectListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Projects')),
      body: const Center(child: Text('Projects (coming soon)')),
    );
  }
}
