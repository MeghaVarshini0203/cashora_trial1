import 'package:material_ui/material_ui.dart';

/// Distinguishes mandatory RBI/general rules from bank-specific policies.
enum PolicyScope {
  rbiRule('RBI / General Rule'),
  bankSpecific('Bank-Specific Policy');

  const PolicyScope(this.label);

  final String label;
}

/// Structured guidance item on Indian banking rights, complaints, or fraud rules.
class BankingRightItem {
  const BankingRightItem({
    required this.title,
    required this.description,
    required this.scope,
    required this.icon,
    this.reference,
  });

  final String title;
  final String description;
  final PolicyScope scope;
  final IconData icon;
  final String? reference;
}

/// Verified official regulatory or government source link.
class OfficialSourceLink {
  const OfficialSourceLink({
    required this.title,
    required this.subtitle,
    required this.url,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String url;
  final IconData icon;
}
