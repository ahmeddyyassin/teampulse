import 'package:material_ui/material_ui.dart';

/// Work area B (see ARCHITECTURE.md section 9).
///
/// Team members of one project: add by email and remove (leaders), change
/// roles (owner), leave the project.
// TODO: Implement. Placeholder only.
class MembersScreen extends StatelessWidget {
  const MembersScreen({super.key, required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Team members')),
      body: Center(
        child: Text(
          'Members of project $projectId\n(coming soon)',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
