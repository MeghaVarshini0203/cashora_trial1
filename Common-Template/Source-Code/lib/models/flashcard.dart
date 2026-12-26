import 'package:material_ui/material_ui.dart';

/// Categories of interactive study flashcards in Cashora.
enum FlashcardCategory {
  atmSafety('ATM Safety', Icons.atm_outlined),
  fraudAwareness('Fraud Awareness', Icons.security_rounded),
  pinProtection('PIN Protection', Icons.pin_outlined),
  emergency('Emergency', Icons.health_and_safety_outlined);

  const FlashcardCategory(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// Interactive two-sided flashcard.
class SafetyFlashcard {
  const SafetyFlashcard({
    required this.id,
    required this.category,
    required this.front,
    required this.back,
  });

  final String id;
  final FlashcardCategory category;
  final String front;
  final String back;
}
