import 'package:material_ui/material_ui.dart';

/// Work area D (see ARCHITECTURE.md section 9).
///
/// Submit proof for one task: take a photo, read the GPS position, upload
/// the photo, then call `submit_proof`.
// TODO: Implement. Placeholder only.
class SubmitProofScreen extends StatelessWidget {
  const SubmitProofScreen({super.key, required this.taskId});

  final String taskId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Submit proof')),
      body: Center(
        child: Text(
          'Proof for task $taskId\n(coming soon)',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
