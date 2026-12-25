import 'package:material_ui/material_ui.dart';

/// Relative threat severity shown on Fraud Awareness cards.
enum FraudRiskLevel {
  high('High Risk'),
  critical('Critical'),
  common('Common Scam');

  const FraudRiskLevel(this.label);

  final String label;
}

/// Educational entry explaining one ATM fraud threat with red flags and defenses.
class FraudTopic {
  const FraudTopic({
    required this.id,
    required this.title,
    required this.summary,
    required this.riskLevel,
    required this.icon,
    required this.explanation,
    required this.warningSigns,
    required this.preventionTips,
    required this.exampleTitle,
    required this.exampleScenario,
  });

  final String id;
  final String title;
  final String summary;
  final FraudRiskLevel riskLevel;
  final IconData icon;
  final String explanation;
  final List<String> warningSigns;
  final List<String> preventionTips;
  final String exampleTitle;
  final String exampleScenario;
}
