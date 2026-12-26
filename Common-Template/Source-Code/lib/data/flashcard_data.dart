import '../models/flashcard.dart';

/// Offline deck of 16 ATM safety flashcards across all 4 required categories.
class FlashcardData {
  FlashcardData._();

  static const List<SafetyFlashcard> cards = [
    // ATM Safety
    SafetyFlashcard(
      id: 'fc-1',
      category: FlashcardCategory.atmSafety,
      front: 'Which ATM location is safest to visit, especially after dark?',
      back: 'A well-lit ATM attached to a bank branch or busy public area with visible security cameras.',
    ),
    SafetyFlashcard(
      id: 'fc-2',
      category: FlashcardCategory.atmSafety,
      front: 'When should you take your debit card out of your wallet?',
      back: 'Before approaching the ATM so you spend less time distracted or flashing cash/cards.',
    ),
    SafetyFlashcard(
      id: 'fc-3',
      category: FlashcardCategory.atmSafety,
      front: 'What must you see on screen before stepping away from the ATM?',
      back: 'The default welcome screen — with your card, cash, and receipt securely tucked away.',
    ),
    SafetyFlashcard(
      id: 'fc-4',
      category: FlashcardCategory.atmSafety,
      front: 'What should you do with printed ATM receipts?',
      back: 'Take them home to reconcile and shred — never drop or toss them inside the booth.',
    ),
    // Fraud Awareness
    SafetyFlashcard(
      id: 'fc-5',
      category: FlashcardCategory.fraudAwareness,
      front: 'What is card skimming?',
      back: 'A hidden overlay on the card slot that secretly copies your magnetic stripe data.',
    ),
    SafetyFlashcard(
      id: 'fc-6',
      category: FlashcardCategory.fraudAwareness,
      front: 'How do you spot a card-trapping device?',
      back: 'Check for loose plastic sleeves, clear tape, or thin film near the card slot mouth.',
    ),
    SafetyFlashcard(
      id: 'fc-7',
      category: FlashcardCategory.fraudAwareness,
      front: 'Why should you ignore helpline stickers pasted beside an ATM screen?',
      back: 'Scammers paste fake numbers to trick you into revealing OTPs or PINs during failures.',
    ),
    SafetyFlashcard(
      id: 'fc-8',
      category: FlashcardCategory.fraudAwareness,
      front: 'What is a cash-trapping strip?',
      back: 'A thin metal or plastic strip taped inside the dispenser shutter that holds back your bills.',
    ),
    // PIN Protection
    SafetyFlashcard(
      id: 'fc-9',
      category: FlashcardCategory.pinProtection,
      front: 'Why cover the keypad even when the ATM booth looks empty?',
      back: 'Hidden pinhole cameras above the screen or in brochure boxes can still record your PIN.',
    ),
    SafetyFlashcard(
      id: 'fc-10',
      category: FlashcardCategory.pinProtection,
      front: 'Name two warning signs of a fake keypad overlay.',
      back: 'Keys feel raised, unusually thick, tilted, loose, or spongy when pressed.',
    ),
    SafetyFlashcard(
      id: 'fc-11',
      category: FlashcardCategory.pinProtection,
      front: 'Should you ever write your PIN inside your wallet or phone notes?',
      back: 'Never. Memorize a random 4-digit PIN unrelated to birthdays or phone numbers.',
    ),
    SafetyFlashcard(
      id: 'fc-12',
      category: FlashcardCategory.pinProtection,
      front: 'What if a bank caller asks you to confirm your PIN or OTP?',
      back: 'Hang up immediately — legitimate banks never ask for PINs, OTPs, or CVVs.',
    ),
    // Emergency
    SafetyFlashcard(
      id: 'fc-13',
      category: FlashcardCategory.emergency,
      front: 'What is the first thing to do if your card is retained by an ATM?',
      back: 'Press Cancel and wait 60 seconds, decline strangers, and freeze the card in your bank app.',
    ),
    SafetyFlashcard(
      id: 'fc-14',
      category: FlashcardCategory.emergency,
      front: 'Under RBI rules, how long do banks have to auto-reverse failed ATM debits?',
      back: 'T + 5 calendar days (else ₹100 per day delay compensation automatically).',
    ),
    SafetyFlashcard(
      id: 'fc-15',
      category: FlashcardCategory.emergency,
      front: 'Which 24×7 helpline in India handles financial cyber fraud?',
      back: 'Call 1930 immediately and report at https://cybercrime.gov.in.',
    ),
    SafetyFlashcard(
      id: 'fc-16',
      category: FlashcardCategory.emergency,
      front: 'Where can you escalate an unresolved Indian bank complaint after 30 days?',
      back: 'The RBI Integrated Ombudsman via https://cms.rbi.org.in (free of cost).',
    ),
  ];
}
