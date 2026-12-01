import 'package:material_ui/material_ui.dart';

/// Work area A (see ARCHITECTURE.md section 9).
///
/// The Settings tab: your name, light/dark mode (ThemeController), the
/// reminder times (opens /settings/notifications) and log out.
// TODO: Implement. Placeholder only.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: const Center(child: Text('Settings (coming soon)')),
    );
  }
}
