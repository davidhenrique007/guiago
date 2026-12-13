import 'package:flutter/material.dart';

import '../../../../design_system/design_system.dart';
import '../../../../l10n/app_localizations.dart';
import '../../application/tasks_view_state.dart';

/// Search box above the Tasks list.
class TasksSearchField extends StatefulWidget {
  const TasksSearchField({required this.onChanged, super.key});

  final ValueChanged<String> onChanged;

  /// The items whose title contains [query], ignoring case and
  /// surrounding spaces. An empty query keeps everything.
  static List<TaskListItem> filter(List<TaskListItem> items, String query) {
    final String needle = query.trim().toLowerCase();
    if (needle.isEmpty) return items;
    return items
        .where((TaskListItem i) => i.title.toLowerCase().contains(needle))
        .toList();
  }

  @override
  State<TasksSearchField> createState() => _TasksSearchFieldState();
}

class _TasksSearchFieldState extends State<TasksSearchField> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    widget.onChanged('');
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return TextField(
      controller: _controller,
      onChanged: widget.onChanged,
      textInputAction: TextInputAction.search,
      style: AppTypography.bodyLarge,
      decoration: InputDecoration(
        hintText: l10n.tasksSearchHint,
        hintStyle: AppTypography.bodyMedium,
        prefixIcon: Icon(Icons.search, color: AppColors.textSecondary),
        suffixIcon: ListenableBuilder(
          listenable: _controller,
          builder: (BuildContext context, _) => _controller.text.isEmpty
              ? const SizedBox.shrink()
              : IconButton(
                  tooltip: l10n.tasksSearchClear,
                  onPressed: _clear,
                  icon: Icon(Icons.close, color: AppColors.textSecondary),
                ),
        ),
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          vertical: AppSpacing.sm,
          horizontal: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          borderSide: BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          borderSide: BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          borderSide: BorderSide(color: AppColors.primary),
        ),
      ),
    );
  }
}
