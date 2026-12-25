import 'package:material_ui/material_ui.dart';

/// A real-world scenario illustrating safe vs. risky ATM behavior.
class GuideExample {
  const GuideExample({
    required this.title,
    required this.scenario,
    required this.isSafe,
  });

  final String title;
  final String scenario;
  final bool isSafe;
}

/// Structured learning module covering one stage of the ATM safety journey.
class AtmGuideModule {
  const AtmGuideModule({
    required this.id,
    required this.stageNumber,
    required this.title,
    required this.shortTitle,
    required this.summary,
    required this.readTime,
    required this.primaryIcon,
    required this.accentIconLeft,
    required this.accentIconRight,
    required this.explanation,
    required this.examples,
    required this.practicalTips,
  });

  final String id;
  final int stageNumber;
  final String title;
  final String shortTitle;
  final String summary;
  final String readTime;
  final IconData primaryIcon;
  final IconData accentIconLeft;
  final IconData accentIconRight;
  final String explanation;
  final List<GuideExample> examples;
  final List<String> practicalTips;
}
