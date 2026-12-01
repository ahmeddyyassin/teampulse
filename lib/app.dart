import 'package:material_ui/material_ui.dart';

/// The root widget of the TeamPulse application.
///
/// Later this will set up providers, the go_router and light/dark themes
/// (see ARCHITECTURE.md). For now it shows a welcome screen.
class TeamPulseApp extends StatelessWidget {
  const TeamPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'TeamPulse',
      home: Scaffold(body: Center(child: Text('Welcome to TeamPulse'))),
    );
  }
}

/// Shown instead of the app when it was started without env.json, so the
/// developer sees how to fix it instead of a crash.
class MissingConfigApp extends StatelessWidget {
  const MissingConfigApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'TeamPulse',
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Supabase settings are missing.\n\n'
              'Create env.json from env.example.json, then start the app with:\n'
              'flutter run --dart-define-from-file=env.json\n\n'
              'See README.md, "First-time setup".',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
