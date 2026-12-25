import 'package:material_ui/material_ui.dart';

import '../core/services/safety_progress_service.dart';
import '../core/theme/app_colors.dart';
import '../data/safety_data.dart';
import '../models/checklist_item.dart';
import '../widgets/responsive_body.dart';

/// Interactive pre-withdrawal ATM safety checklist.
class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  late List<AtmChecklistItem> _items;

  @override
  void initState() {
    super.initState();
    final savedIds = SafetyProgressService.instance.completedChecklistIds;
    _items = SafetyData.defaultChecklist
        .map((item) => item.copyWith(isCompleted: savedIds.contains(item.id)))
        .toList();
  }

  int get _completedCount => _items.where((item) => item.isCompleted).length;

  void _syncProgress() {
    final doneIds = _items
        .where((item) => item.isCompleted)
        .map((item) => item.id)
        .toSet();
    SafetyProgressService.instance.updateCompletedChecklist(doneIds);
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
    final allDone = _completedCount == _items.length;

    return SafeArea(
      child: SingleChildScrollView(
        child: ResponsiveBody(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                          Expanded(
                            child: Text(
                              allDone
                                  ? 'All safety checks complete'
                                  : '$_completedCount of ${_items.length} checks completed',
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: allDone
                                    ? AppColors.success
                                    : colorScheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                          if (_completedCount > 0)
                            TextButton(
                              onPressed: _resetAll,
                              child: const Text('Reset'),
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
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
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ..._items.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: CheckboxListTile(
                      value: item.isCompleted,
                      onChanged: (_) => _toggle(item.id),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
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
        ),
      ),
    );
  }
}
