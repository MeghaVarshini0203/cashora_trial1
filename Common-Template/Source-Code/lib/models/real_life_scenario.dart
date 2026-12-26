import 'package:material_ui/material_ui.dart';

/// Practical real-life ATM situation with multiple-choice responses.
class RealLifeScenario {
  const RealLifeScenario({
    required this.id,
    required this.category,
    required this.title,
    required this.situation,
    required this.icon,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String category;
  final String title;
  final String situation;
  final IconData icon;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
