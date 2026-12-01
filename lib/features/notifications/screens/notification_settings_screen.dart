import 'package:material_ui/material_ui.dart';

import '../../../core/services/notification_service.dart';

/// Work area F (see ARCHITECTURE.md section 9).
///
/// Shows when deadline reminders arrive. The times are fixed for the MVP
/// (changing them is postponed), so this screen only displays them.
class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final times = NotificationService.reminderOffsets
        .map((offset) => '${offset.inHours} h')
        .join(' and ');
    return Scaffold(
      appBar: AppBar(title: const Text('Reminders')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'You get a reminder $times before the deadline of each task '
            'assigned to you.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
