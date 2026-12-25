import 'package:material_ui/material_ui.dart';

/// Transaction stage grouping items in Cashora's interactive ATM Safety Checklist.
enum ChecklistPhase {
  before('Before Transaction', 'Before', Icons.shield_outlined),
  during('During Transaction', 'During', Icons.atm_outlined),
  after('After Transaction', 'After', Icons.verified_user_outlined);

  const ChecklistPhase(this.label, this.shortLabel, this.icon);

  final String label;
  final String shortLabel;
  final IconData icon;
}

/// Interactive item on the Before / During / After ATM safety checklist.
class AtmChecklistItem {
  const AtmChecklistItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.phase,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final ChecklistPhase phase;
  final bool isCompleted;

  AtmChecklistItem copyWith({bool? isCompleted}) {
    return AtmChecklistItem(
      id: id,
      title: title,
      subtitle: subtitle,
      phase: phase,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
