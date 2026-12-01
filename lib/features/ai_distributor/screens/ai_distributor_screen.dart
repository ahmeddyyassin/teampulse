import 'package:material_ui/material_ui.dart';

/// Work area F (see ARCHITECTURE.md section 9).
///
/// AI Task Distributor (leaders only): shows suggested assignments for the
/// project's unassigned tasks. The leader accepts, changes or skips each one,
/// and only accepted suggestions are assigned. See ARCHITECTURE.md section 6.
// TODO: Implement. Placeholder only.
class AiDistributorScreen extends StatelessWidget {
  const AiDistributorScreen({super.key, required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Task Distributor')),
      body: Center(
        child: Text(
          'Suggested assignments for project $projectId\n(coming soon)',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
