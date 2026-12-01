import 'package:material_ui/material_ui.dart';

/// Work area B (see ARCHITECTURE.md section 9).
///
/// One project: its progress and tasks, with buttons to open members, chat,
/// new task, proof review, the proof map and (leaders) the AI Task Distributor.
// TODO: Implement. Placeholder only.
class ProjectDetailScreen extends StatelessWidget {
  const ProjectDetailScreen({super.key, required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Project')),
      body: Center(
        child: Text(
          'Project $projectId\n(coming soon)',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
