import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const TeamPulseApp());
}

/// The root widget of the TeamPulse application.
class TeamPulseApp extends StatelessWidget {
  const TeamPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'TeamPulse',
      home: Scaffold(
        body: Center(
          child: Text('Welcome to TeamPulse'),
        ),
      ),
    );
  }
}
