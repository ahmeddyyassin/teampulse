import 'package:material_ui/material_ui.dart';

/// Work area E (see ARCHITECTURE.md section 9).
///
/// Group chat for one project (Supabase Realtime).
// TODO: Implement. Placeholder only.
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key, required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Group chat')),
      body: Center(
        child: Text(
          'Chat for project $projectId\n(coming soon)',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
