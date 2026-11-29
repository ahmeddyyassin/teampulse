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
