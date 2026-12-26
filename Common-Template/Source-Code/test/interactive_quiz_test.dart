import 'dart:math';

import 'package:cashora/core/services/quiz_history_service.dart';
import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/data/quiz_data.dart';
import 'package:cashora/models/quiz_models.dart';
import 'package:cashora/screens/quiz_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    QuizHistoryService.instance.resetForTesting();
  });

  test('Quiz bank has at least 30 valid 4-option MCQs across all levels', () {
    expect(QuizData.questions.length, greaterThanOrEqualTo(30));
    expect(
      QuizData.questions.where((q) => q.difficulty == QuizDifficulty.easy).length,
      greaterThanOrEqualTo(10),
    );
    expect(
      QuizData.questions
          .where((q) => q.difficulty == QuizDifficulty.medium)
          .length,
      greaterThanOrEqualTo(10),
    );
    expect(
      QuizData.questions.where((q) => q.difficulty == QuizDifficulty.hard).length,
      greaterThanOrEqualTo(10),
    );

    final ids = <String>{};
    for (final q in QuizData.questions) {
      expect(ids.add(q.id), isTrue);
      expect(q.options.length, 4);
      expect(q.correctIndex, inInclusiveRange(0, 3));
      expect(q.explanation.trim(), isNotEmpty);
    }
  });

  test('Session builder randomises questions and options preserving answer key',
      () {
    final sessionA = QuizData.buildSession(
      difficulty: QuizDifficulty.medium,
      random: Random(1),
    );
    final sessionB = QuizData.buildSession(
      difficulty: QuizDifficulty.medium,
      random: Random(42),
    );

    expect(sessionA.length, 12);
    expect(sessionB.length, 12);
    // Different seeds produce different ordering
    expect(
      sessionA.map((s) => s.question.id).toList(),
      isNot(equals(sessionB.map((s) => s.question.id).toList())),
    );
    // Correct option text always matches original question's answer
    for (final item in sessionA) {
      expect(
        item.shuffledOptions[item.correctOptionIndex],
        item.question.options[item.question.correctIndex],
      );
    }
  });

  testWidgets(
      'Completing Easy 5-question quiz shows feedback, results, saves history and retries',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const Scaffold(
          body: QuizScreen(shuffleQuestions: false),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('ATM Safety Quiz'), findsOneWidget);
    expect(find.text('36 MCQs • Easy, Medium & Hard'), findsOneWidget);

    await tester.tap(find.text('Easy (12)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('5 Questions'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start Quiz'));
    await tester.pumpAndSettle();

    final expected = QuizData.buildSession(
      difficulty: QuizDifficulty.easy,
      maxQuestions: 5,
      shuffle: false,
    );

    for (var i = 0; i < expected.length; i++) {
      expect(find.text('Question ${i + 1} of 5'), findsOneWidget);
      final correctText =
          expected[i].shuffledOptions[expected[i].correctOptionIndex];
      await tester.ensureVisible(find.text(correctText));
      await tester.tap(find.text(correctText));
      await tester.pumpAndSettle();

      // Instant feedback & explanation shown
      expect(find.text('Correct!'), findsOneWidget);
      expect(find.text(expected[i].question.explanation), findsOneWidget);

      final actionLabel = i < expected.length - 1 ? 'Next question' : 'View results';
      await tester.ensureVisible(find.text(actionLabel));
      await tester.tap(find.text(actionLabel));
      await tester.pumpAndSettle();
    }

    // Results view
    expect(find.text('100%'), findsOneWidget);
    expect(find.text('Easy • 5 out of 5 correct'), findsOneWidget);
    expect(find.text('Retry quiz'), findsOneWidget);
    expect(QuizHistoryService.instance.totalAttempts, 1);
    expect(QuizHistoryService.instance.bestPercentage, 100);

    // Return to lobby and verify saved history is displayed
    await tester.tap(find.text('Change level & view history'));
    await tester.pumpAndSettle();
    expect(find.text('Easy • 5/5 correct'), findsOneWidget);

    // Verify persisted in SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('quiz_attempt_history'), isNotNull);
  });
}
