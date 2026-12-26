import 'package:cashora/core/services/daily_challenge_service.dart';
import 'package:cashora/core/services/quiz_history_service.dart';
import 'package:cashora/core/services/safety_progress_service.dart';
import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/screens/learning_progress_screen.dart';
import 'package:cashora/widgets/progress_charts.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    SafetyProgressService.instance.resetForTesting();
    QuizHistoryService.instance.resetForTesting();
    DailyChallengeService.instance.resetForTesting();
  });

  testWidgets('Learning Progress dashboard displays charts and live stats', (
    WidgetTester tester,
  ) async {
    await SafetyProgressService.instance.markTipRead('well-lit-atm');
    await QuizHistoryService.instance.recordAttempt(
      difficultyLabel: 'Easy',
      score: 4,
      totalQuestions: 5,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const LearningProgressScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Learning Progress'), findsOneWidget);
    expect(find.byType(ProgressDonutChart), findsOneWidget);
    expect(find.byType(ProgressBarChart), findsOneWidget);
    expect(find.text('1/8'), findsOneWidget);
    expect(find.text('1 (Best 80%)'), findsOneWidget);
    expect(find.text('Easy Quiz'), findsOneWidget);
  });
}
