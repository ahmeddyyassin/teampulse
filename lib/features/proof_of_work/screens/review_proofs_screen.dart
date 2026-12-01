import 'package:material_ui/material_ui.dart';

/// Work area D (see ARCHITECTURE.md section 9).
///
/// Proofs waiting for review in one project (leaders): approve, or reject
/// with a reason.
// TODO: Implement. Placeholder only.
class ReviewProofsScreen extends StatelessWidget {
  const ReviewProofsScreen({super.key, required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Review proofs')),
      body: Center(
        child: Text(
          'Proofs to review in project $projectId\n(coming soon)',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
