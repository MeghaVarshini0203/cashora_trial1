import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/services/safety_progress_service.dart';
import '../core/theme/app_colors.dart';
import '../data/safety_data.dart';
import '../models/checklist_item.dart';
import '../widgets/responsive_body.dart';

/// Interactive Before / During / After ATM safety checklist with completion
/// percentage, live safety score, reset confirmation, and local persistence.
class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  final SafetyProgressService _progress = SafetyProgressService.instance;
  ChecklistPhase? _selectedPhase;
  late List<AtmChecklistItem> _items;

  @override
  void initState() {
    super.initState();
    _items = _buildItemsFromSaved();
    _progress.addListener(_handleProgressUpdated);
    _progress.load();
  }

  @override
  void dispose() {
    _progress.removeListener(_handleProgressUpdated);
    super.dispose();
  }

  List<AtmChecklistItem> _buildItemsFromSaved() {
    final savedIds = _progress.completedChecklistIds;
    return SafetyData.defaultChecklist
        .map((item) => item.copyWith(isCompleted: savedIds.contains(item.id)))
        .toList();
  }

  void _handleProgressUpdated() {
    if (!mounted) return;
    setState(() {
      _items = _buildItemsFromSaved();
    });
  }

  int get _completedCount => _items.where((item) => item.isCompleted).length;

  int get _completionPercent =>
      _items.isEmpty ? 0 : ((_completedCount / _items.length) * 100).round();

  int _completedInPhase(ChecklistPhase phase) {
    return _items
        .where((item) => item.phase == phase && item.isCompleted)
        .length;
  }

  int _totalInPhase(ChecklistPhase phase) {
    return _items.where((item) => item.phase == phase).length;
  }

  void _syncProgress() {
    final doneIds = _items
        .where((item) => item.isCompleted)
        .map((item) => item.id)
        .toSet();
    _progress.updateCompletedChecklist(doneIds);
  }

  void _toggle(String id) {
    setState(() {
      _items = _items.map((item) {
        if (item.id != id) return item;
        return item.copyWith(isCompleted: !item.isCompleted);
      }).toList();
    });
    _syncProgress();
  }

  Future<void> _confirmReset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Reset checklist?'),
          content: const Text(
            'This will clear all checked Before, During, and After items and update your Safety Score.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.danger,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Reset'),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      _resetAll();
    }
  }

  void _resetAll() {
    setState(() {
      _items = _items.map((item) => item.copyWith(isCompleted: false)).toList();
    });
    _syncProgress();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final progress = _items.isEmpty ? 0.0 : _completedCount / _items.length;
    final allDone = _completedCount == _items.length && _items.isNotEmpty;
    final phasesToShow = _selectedPhase == null
        ? ChecklistPhase.values
        : <ChecklistPhase>[_selectedPhase!];

    return SafeArea(
      child: SingleChildScrollView(
        child: ResponsiveBody(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Summary card: Completion % + Safety Score + Reset confirmation
              Card(
                color: allDone
                    ? AppColors.successContainer
                    : colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            width: 62,
                            height: 62,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                CircularProgressIndicator(
                                  value: progress,
                                  strokeWidth: 6,
                                  backgroundColor:
                                      Colors.white.withValues(alpha: 0.72),
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    allDone
                                        ? AppColors.success
                                        : AppColors.primary,
                                  ),
                                  strokeCap: StrokeCap.round,
                                ),
                                Center(
                                  child: Text(
                                    '$_completionPercent%',
                                    style: textTheme.labelLarge?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: allDone
                                          ? AppColors.success
                                          : colorScheme.onPrimaryContainer,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  allDone
                                      ? 'All safety checks complete'
                                      : '$_completedCount of ${_items.length} checks completed',
                                  style: textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: allDone
                                        ? AppColors.success
                                        : colorScheme.onPrimaryContainer,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Overall Safety Score: ${_progress.safetyScore}%',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: allDone
                                        ? AppColors.success
                                        : colorScheme.onPrimaryContainer,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Progress is saved automatically on this device.',
                                  style: textTheme.labelSmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 8,
                          backgroundColor: Colors.white.withValues(alpha: 0.7),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            allDone ? AppColors.success : AppColors.primary,
                          ),
                        ),
                      ),
                      if (_completedCount > 0) ...[
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton.icon(
                            onPressed: _confirmReset,
                            icon: const Icon(Icons.refresh_rounded, size: 18),
                            label: const Text('Reset checklist'),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Phase filter chips (All / Before / During / After)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text('All ($_completedCount/${_items.length})'),
                        selected: _selectedPhase == null,
                        onSelected: (_) =>
                            setState(() => _selectedPhase = null),
                      ),
                    ),
                    ...ChecklistPhase.values.map((phase) {
                      final done = _completedInPhase(phase);
                      final total = _totalInPhase(phase);
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text('${phase.shortLabel} ($done/$total)'),
                          selected: _selectedPhase == phase,
                          onSelected: (_) => setState(
                            () => _selectedPhase =
                                _selectedPhase == phase ? null : phase,
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Grouped Before / During / After sections
              ...phasesToShow.map((phase) {
                final phaseItems =
                    _items.where((item) => item.phase == phase).toList();
                final done = _completedInPhase(phase);
                final total = phaseItems.length;
                final phaseComplete = done == total && total > 0;

                return Padding(
                  padding: const EdgeInsets.only(
                    bottom: AppConstants.sectionSpacing - 6,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            phase.icon,
                            size: 19,
                            color: phaseComplete
                                ? AppColors.success
                                : colorScheme.primary,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              phase.label,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: phaseComplete
                                  ? AppColors.successContainer
                                  : colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '$done/$total',
                              style: textTheme.labelSmall?.copyWith(
                                color: phaseComplete
                                    ? AppColors.success
                                    : colorScheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ...phaseItems.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Card(
                            child: CheckboxListTile(
                              value: item.isCompleted,
                              onChanged: (_) => _toggle(item.id),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppConstants.cardRadius,
                                ),
                              ),
                              controlAffinity: ListTileControlAffinity.leading,
                              title: Text(
                                item.title,
                                style: textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  decoration: item.isCompleted
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Text(
                                  item.subtitle,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
