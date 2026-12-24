import 'package:material_ui/material_ui.dart';

/// Categories of ATM safety guidance in Cashora.
enum SafetyCategory {
  beforeVisit('Before You Go', Icons.shield_outlined),
  atMachine('At the ATM', Icons.atm_outlined),
  cardSkimming('Skimming & Scams', Icons.warning_amber_rounded),
  afterVisit('After Withdrawal', Icons.verified_user_outlined);

  const SafetyCategory(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// A structured ATM safety tip shown across Home, Guides, and Detail views.
class SafetyTip {
  const SafetyTip({
    required this.id,
    required this.title,
    required this.summary,
    required this.category,
    required this.icon,
    required this.steps,
    this.isFeatured = false,
  });

  final String id;
  final String title;
  final String summary;
  final SafetyCategory category;
  final IconData icon;
  final List<String> steps;
  final bool isFeatured;
}
