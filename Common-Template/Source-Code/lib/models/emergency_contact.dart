import 'package:material_ui/material_ui.dart';

/// Emergency action card model for urgent ATM situations.
class EmergencyAction {
  const EmergencyAction({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.steps,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final List<String> steps;
}
