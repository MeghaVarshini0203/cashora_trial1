import 'package:material_ui/material_ui.dart';

/// Priority indicator for ATM transaction issues.
enum ProblemUrgency {
  immediate('Immediate Action'),
  high('High Priority'),
  standard('Standard Dispute');

  const ProblemUrgency(this.label);

  final String label;
}

/// Guided ATM transaction problem scenario with complaint and record-keeping steps.
class ProblemScenario {
  const ProblemScenario({
    required this.id,
    required this.title,
    required this.summary,
    required this.urgency,
    required this.icon,
    required this.expectedTimeline,
    required this.immediateSteps,
    required this.avoidList,
    required this.complaintSteps,
    required this.recordsToKeep,
  });

  final String id;
  final String title;
  final String summary;
  final ProblemUrgency urgency;
  final IconData icon;
  final String expectedTimeline;
  final List<String> immediateSteps;
  final List<String> avoidList;
  final List<String> complaintSteps;
  final List<String> recordsToKeep;
}
