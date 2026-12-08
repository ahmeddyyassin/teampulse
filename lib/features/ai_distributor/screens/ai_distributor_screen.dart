import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/services/supabase_service.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/empty_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../data/ai_distributor_repository.dart';
import '../state/ai_distributor_controller.dart';

/// Work area F (see ARCHITECTURE.md section 9).
///
/// AI Task Distributor (leaders only): shows suggested assignments for the
/// project's unassigned tasks. The leader accepts, changes or skips each one,
/// and only accepted suggestions are assigned. See ARCHITECTURE.md section 6.
class AiDistributorScreen extends StatelessWidget {
  const AiDistributorScreen({
    super.key,
    required this.projectId,
    this.repository,
  });

  final String projectId;

  /// Tests pass a fake; the app uses the real repository.
  final AiDistributorRepository? repository;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) {
        final supabase = context.read<SupabaseService>();
        return AiDistributorController(
          repository: repository ?? AiDistributorRepository(supabase.client),
          projectId: projectId,
          userId: supabase.currentUserId,
        )..load();
      },
      child: const _AiDistributorView(),
    );
  }
}

class _AiDistributorView extends StatelessWidget {
  const _AiDistributorView();

  Future<void> _assign(BuildContext context) async {
    final controller = context.read<AiDistributorController>();
    final summary = await controller.assignAccepted();
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(summary)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<AiDistributorController>();
    return Scaffold(
      appBar: AppBar(title: const Text('AI Task Distributor')),
      body: _body(context, controller),
    );
  }

  Widget _body(BuildContext context, AiDistributorController controller) {
    if (controller.isLoading) return const LoadingView();
    if (controller.error != null) {
      return ErrorView(message: controller.error!, onRetry: controller.load);
    }
    if (!controller.isLeader) {
      return const EmptyView(
        message: 'Only project leaders can use the AI Task Distributor.',
        icon: Icons.lock_outline,
      );
    }
    final theme = Theme.of(context);
    final busy = controller.isSuggesting || controller.isAssigning;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'The AI suggests who should do each unassigned task, based '
                  "on everyone's current workload and each task's priority "
                  'and deadline. Nothing is assigned until you approve it. '
                  "Members' names are never sent to the AI.",
                ),
                const SizedBox(height: 16),
                AppButton(
                  label: controller.suggestions.isEmpty
                      ? 'Suggest assignments'
                      : 'Ask again',
                  isLoading: controller.isSuggesting,
                  onPressed: busy ? null : controller.suggest,
                ),
                if (controller.suggestError != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    controller.suggestError!,
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
                  const Text('You can still assign tasks by hand from each '
                      "task's Edit screen."),
                ],
                if (controller.message != null) ...[
                  const SizedBox(height: 12),
                  Text(controller.message!),
                ],
                for (final suggestion in controller.suggestions)
                  _SuggestionCard(
                    key: ValueKey(suggestion.taskId),
                    suggestion: suggestion,
                    controller: controller,
                    enabled: !busy,
                  ),
                if (controller.suggestions.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  AppButton(
                    label: 'Assign ${controller.acceptedCount} accepted',
                    isLoading: controller.isAssigning,
                    onPressed: busy || controller.acceptedCount == 0
                        ? null
                        : () => _assign(context),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SuggestionCard extends StatelessWidget {
  const _SuggestionCard({
    super.key,
    required this.suggestion,
    required this.controller,
    required this.enabled,
  });

  final AssignmentSuggestion suggestion;
  final AiDistributorController controller;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final chosen = controller.choices[suggestion.taskId];
    final skipped = chosen == null;

    return Card(
      margin: const EdgeInsets.only(top: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(suggestion.taskTitle, style: theme.textTheme.titleMedium),
            Text(
              '${suggestion.priority.label} priority · due '
              '${DateFormatter.dateTime(suggestion.dueDate)}',
              style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.auto_awesome, size: 16, color: theme.colorScheme.primary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Suggested: ${suggestion.memberName}. ${suggestion.reason}',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String?>(
              key: ValueKey('${suggestion.taskId}-$chosen'),
              initialValue: chosen,
              decoration: const InputDecoration(labelText: 'Assign to'),
              items: [
                const DropdownMenuItem(value: null, child: Text('Skip this task')),
                for (final member in controller.members)
                  DropdownMenuItem(
                    value: member.userId,
                    child: Text(controller.nameOf(member.userId)),
                  ),
              ],
              onChanged: enabled
                  ? (value) => controller.choose(suggestion.taskId, value)
                  : null,
            ),
            if (skipped)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  'Skipped: this task stays unassigned.',
                  style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
