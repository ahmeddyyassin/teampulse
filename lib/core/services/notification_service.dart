import '../models/task.dart';

/// Shared file: changes need team approval.
/// The method bodies are built by work area F (ARCHITECTURE.md section 6).
///
/// Deadline reminders as local notifications on the phone. Reminders are
/// only for tasks assigned to the current user that aren't done.
///
/// NOT BUILT YET (work area F): every method safely does nothing until then,
/// so the app can already call them. No method may throw: a reminder that
/// fails must never stop the app or a task action.
class NotificationService {
  /// Fixed for the MVP: 24 hours and 1 hour before the deadline. A reminder
  /// time that has already passed is skipped. (A settings screen to change
  /// these is postponed.)
  static const reminderOffsets = [Duration(hours: 24), Duration(hours: 1)];

  /// Called once in main.dart, before the app starts.
  /// To build: set up flutter_local_notifications and the time zone, and ask
  /// for notification permission (Android 13+). Catch every error.
  Future<void> init() async {}

  /// Schedules the reminders for one task, replacing any old ones.
  /// Use inexact alarms (`AndroidScheduleMode.inexactAllowWhileIdle`).
  Future<void> scheduleDeadlineReminders(Task task) async {}

  /// Cancels a task's reminders, for example when it's done or deleted.
  Future<void> cancelReminders(String taskId) async {}

  /// Cancels all reminders and schedules fresh ones for [myTasks].
  /// Called when "My tasks" loads.
  Future<void> rescheduleAll(List<Task> myTasks) async {}
}
