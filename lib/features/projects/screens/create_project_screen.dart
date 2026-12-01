import 'package:material_ui/material_ui.dart';

/// Work area B (see ARCHITECTURE.md section 9).
///
/// Create project screen: name and description. The creator becomes the
/// project's owner and leader automatically.
// TODO: Implement. Placeholder only.
class CreateProjectScreen extends StatelessWidget {
  const CreateProjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New project')),
      body: const Center(child: Text('New project (coming soon)')),
    );
  }
}
