import 'package:material_ui/material_ui.dart';

import '../../../core/models/project_member.dart';
import '../../../core/utils/error_messages.dart';
import '../../../core/utils/text_helpers.dart';
import '../data/ai_distributor_repository.dart';

/// Work area F (see ARCHITECTURE.md section 6 and 9).
///
/// AI Task Distributor screen state. For each suggestion the leader keeps
/// the AI's member, picks another member, or skips it. Only kept
/// suggestions are assigned, and only when the leader confirms.
class AiDistributorController extends ChangeNotifier {
  AiDistributorController({
    required this._repository,
    required this.projectId,
    required this.userId,
  });

  final AiDistributorRepository _repository;
  final String projectId;
  final String? userId;

  bool isLoading = false;
  String? error;
  List<ProjectMember> members = [];

  bool isSuggesting = false;
  String? suggestError;

  /// Set after a request: the server's note when there are no suggestions.
  String? message;
  List<AssignmentSuggestion> suggestions = [];

  /// The chosen member for each task id; null means "skip".
  final Map<String, String?> choices = {};

  bool isAssigning = false;

  bool _disposed = false;

  bool get isLeader => members.any((m) => m.userId == userId && m.isLeader);

  int get acceptedCount => choices.values.where((v) => v != null).length;

  String nameOf(String memberId) {
    for (final member in members) {
      if (member.userId == memberId) {
        return displayName(userId: memberId, profile: member.profile);
      }
    }
    return 'Former member';
  }

  Future<void> load() async {
    isLoading = true;
    error = null;
    _notify();
    try {
      members = await _repository.fetchMembers(projectId);
    } catch (e) {
      error = "Couldn't load the project. ${friendlyError(e)}";
    }
    isLoading = false;
    _notify();
  }

  /// One request per press, for this project only.
  Future<void> suggest() async {
    if (isSuggesting) return;
    isSuggesting = true;
    suggestError = null;
    message = null;
    _notify();
    try {
      final (list, note) = await _repository.suggest(projectId);
      suggestions = list;
      message = note;
      choices
        ..clear()
        ..addEntries(list.map((s) => MapEntry(s.taskId, s.userId)));
    } catch (e) {
      suggestions = [];
      choices.clear();
      suggestError = friendlyError(e);
    }
    isSuggesting = false;
    _notify();
  }

  /// [memberId] null skips the task.
  void choose(String taskId, String? memberId) {
    choices[taskId] = memberId;
    _notify();
  }

  /// Assigns every kept suggestion. Returns a summary for the user.
  Future<String> assignAccepted() async {
    isAssigning = true;
    _notify();
    var assigned = 0;
    final failedIds = <String>{};
    final failed = <String>[];
    for (final suggestion in suggestions) {
      final memberId = choices[suggestion.taskId];
      if (memberId == null) continue;
      try {
        final ok = await _repository.assign(
          taskId: suggestion.taskId,
          userId: memberId,
        );
        if (ok) {
          assigned++;
          continue;
        }
      } catch (_) {
        // counted as failed below
      }
      failedIds.add(suggestion.taskId);
      failed.add(suggestion.taskTitle);
    }
    // Done ones leave the list; failed ones stay so the leader can see them.
    suggestions = suggestions
        .where((s) => choices[s.taskId] == null || failedIds.contains(s.taskId))
        .toList();
    choices.removeWhere((id, _) => !suggestions.any((s) => s.taskId == id));
    isAssigning = false;
    _notify();

    final done = '$assigned ${assigned == 1 ? 'task' : 'tasks'} assigned.';
    if (failed.isEmpty) return done;
    return '$done Not assigned (changed meanwhile, or not allowed): '
        '${failed.join(', ')}.';
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
