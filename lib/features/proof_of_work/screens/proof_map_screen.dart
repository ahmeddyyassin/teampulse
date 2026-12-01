import 'package:material_ui/material_ui.dart';

/// Work area D (see ARCHITECTURE.md section 9).
///
/// Google Map with a marker for each proof of work in one project.
// TODO: Implement. Placeholder only.
class ProofMapScreen extends StatelessWidget {
  const ProofMapScreen({super.key, required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Proof map')),
      body: Center(
        child: Text(
          'Map of proofs for project $projectId\n(coming soon)',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
