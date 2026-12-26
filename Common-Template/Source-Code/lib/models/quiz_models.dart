/// Difficulty tiers for Cashora's interactive ATM Safety Quiz.
enum QuizDifficulty {
  easy('Easy'),
  medium('Medium'),
  hard('Hard');

  const QuizDifficulty(this.label);

  final String label;

  static QuizDifficulty fromName(String name) {
    return QuizDifficulty.values.firstWhere(
      (level) => level.name == name,
      orElse: () => QuizDifficulty.easy,
    );
  }
}

/// A single ATM safety multiple-choice question with four options.
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.difficulty,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final QuizDifficulty difficulty;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

/// A quiz question paired with its shuffled option order for one session.
class QuizSessionItem {
  const QuizSessionItem({
    required this.question,
    required this.shuffledOptions,
    required this.correctOptionIndex,
  });

  final QuizQuestion question;
  final List<String> shuffledOptions;
  final int correctOptionIndex;
}

/// Persisted summary of a completed quiz attempt.
class QuizAttemptRecord {
  const QuizAttemptRecord({
    required this.id,
    required this.difficultyLabel,
    required this.score,
    required this.totalQuestions,
    required this.completedAt,
  });

  final String id;
  final String difficultyLabel;
  final int score;
  final int totalQuestions;
  final DateTime completedAt;

  int get percentage =>
      totalQuestions == 0 ? 0 : ((score / totalQuestions) * 100).round();

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'difficultyLabel': difficultyLabel,
      'score': score,
      'totalQuestions': totalQuestions,
      'completedAt': completedAt.toIso8601String(),
    };
  }

  factory QuizAttemptRecord.fromJson(Map<String, dynamic> json) {
    return QuizAttemptRecord(
      id: json['id'] as String? ?? '',
      difficultyLabel: json['difficultyLabel'] as String? ?? 'Mixed',
      score: (json['score'] as num?)?.toInt() ?? 0,
      totalQuestions: (json['totalQuestions'] as num?)?.toInt() ?? 0,
      completedAt: DateTime.tryParse(json['completedAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
