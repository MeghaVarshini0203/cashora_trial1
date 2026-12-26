import 'dart:math';

import '../models/quiz_models.dart';

/// 36 curated ATM safety MCQs across Easy (12), Medium (12), and Hard (12) levels.
class QuizData {
  QuizData._();

  static const List<QuizQuestion> questions = [
    // ── EASY (12) ──────────────────────────────────────────────────────────
    QuizQuestion(
      id: 'e1',
      difficulty: QuizDifficulty.easy,
      question:
          'What should you do if the ATM card slot looks loose or bulky?',
      options: [
        'Push your card in harder',
        'Leave immediately and notify the bank',
        'Ask a nearby stranger to test it',
        'Cover the slot with your hand',
      ],
      correctIndex: 1,
      explanation:
          'A loose or bulky bezel may be a card skimmer. Avoid using the machine and alert the bank.',
    ),
    QuizQuestion(
      id: 'e2',
      difficulty: QuizDifficulty.easy,
      question: 'When entering your ATM PIN, what is the safest habit?',
      options: [
        'Type quickly without looking',
        'Say the digits softly to stay focused',
        'Shield the keypad with your free hand',
        'Wait until someone stands beside you',
      ],
      correctIndex: 2,
      explanation:
          'Covering the keypad blocks both shoulder-surfers and hidden pinhole cameras.',
    ),
    QuizQuestion(
      id: 'e3',
      difficulty: QuizDifficulty.easy,
      question:
          'A stranger offers to help when your card appears stuck. You should:',
      options: [
        'Politely decline and contact your bank directly',
        'Give them your PIN so they can press Cancel',
        'Step away and let them try the keypad',
        'Share your phone number with them',
      ],
      correctIndex: 0,
      explanation:
          'Unsolicited help is a common distraction scam. Never share your PIN or hand over control.',
    ),
    QuizQuestion(
      id: 'e4',
      difficulty: QuizDifficulty.easy,
      question: 'After withdrawing cash from an ATM, what comes first?',
      options: [
        'Count every bill slowly at the machine',
        'Leave your receipt inside the dispenser',
        'Put your card and cash away safely before leaving',
        'Walk away while the menu is still open',
      ],
      correctIndex: 2,
      explanation:
          'Wait for the welcome screen, tuck your card and cash securely away, then leave calmly.',
    ),
    QuizQuestion(
      id: 'e5',
      difficulty: QuizDifficulty.easy,
      question: 'Which ATM location is generally safest to use?',
      options: [
        'An isolated kiosk in an unlit alley',
        'A well-lit bank branch ATM with visible cameras',
        'A broken machine outside an empty building',
        'Any machine with handwritten instructions taped on',
      ],
      correctIndex: 1,
      explanation:
          'Well-lit, staffed, or busy bank branch ATMs lower the risk of tampering and personal threats.',
    ),
    QuizQuestion(
      id: 'e6',
      difficulty: QuizDifficulty.easy,
      question: 'Where should you keep your ATM PIN?',
      options: [
        'Written on a sticky note inside your wallet',
        'Saved in your phone contact list as "Bank"',
        'Memorized and never written on or near your card',
        'Shared with close friends in case you forget',
      ],
      correctIndex: 2,
      explanation:
          'Keeping your PIN only in your memory prevents thieves from immediately using a stolen or lost card.',
    ),
    QuizQuestion(
      id: 'e7',
      difficulty: QuizDifficulty.easy,
      question: 'When should you take your debit card out of your wallet?',
      options: [
        'After reaching inside the ATM booth and turning around',
        'Before walking up to the ATM so your wallet stays tucked away',
        'Hand it to a bystander while you count money',
        'Wait until someone behind you asks to hurry',
      ],
      correctIndex: 1,
      explanation:
          'Having your card ready before approaching reduces distraction and avoids flashing your wallet near the ATM.',
    ),
    QuizQuestion(
      id: 'e8',
      difficulty: QuizDifficulty.easy,
      question: 'What should you do with a printed ATM receipt?',
      options: [
        'Drop it on the ATM floor',
        'Toss it intact into the booth trash bin',
        'Keep it safely or shred it later',
        'Give it to the next person in line',
      ],
      correctIndex: 2,
      explanation:
          'Receipts contain transaction details and partial account information. Keep them for reconciliation or shred them.',
    ),
    QuizQuestion(
      id: 'e9',
      difficulty: QuizDifficulty.easy,
      question: 'Which PIN is the hardest for a fraudster to guess?',
      options: [
        '1234',
        'Your birth year (e.g., 1998)',
        '1111',
        'A random 4-digit number unrelated to personal dates',
      ],
      correctIndex: 3,
      explanation:
          'Avoid sequential numbers, repeated digits, birthdays, or phone suffixes when choosing a PIN.',
    ),
    QuizQuestion(
      id: 'e10',
      difficulty: QuizDifficulty.easy,
      question: 'Before walking away from an ATM, confirm the screen shows:',
      options: [
        'Your current account balance',
        'The "Another transaction?" prompt',
        'The default welcome screen with your card retrieved',
        'Your last 5 mini-statement entries',
      ],
      correctIndex: 2,
      explanation:
          'Waiting for the welcome screen ensures your session is completely closed and unavailable to the next person.',
    ),
    QuizQuestion(
      id: 'e11',
      difficulty: QuizDifficulty.easy,
      question: 'If you feel threatened or unsafe while inside an ATM booth:',
      options: [
        'Stay and finish printing your receipt first',
        'Leave immediately for a staffed, well-lit area',
        'Argue with the person loitering outside',
        'Keep your eyes strictly on the keypad',
      ],
      correctIndex: 1,
      explanation:
          'Your personal safety always comes first. Cards can be frozen later from a safe location.',
    ),
    QuizQuestion(
      id: 'e12',
      difficulty: QuizDifficulty.easy,
      question: 'Which notification helps you detect ATM fraud fastest?',
      options: [
        'Quarterly paper statements sent by post',
        'Instant SMS and mobile app transaction alerts',
        'Asking a friend once a month',
        'Disabling all bank emails',
      ],
      correctIndex: 1,
      explanation:
          'Real-time alerts let you spot and report unauthorized debits immediately, limiting potential loss.',
    ),

    // ── MEDIUM (12) ────────────────────────────────────────────────────────
    QuizQuestion(
      id: 'm1',
      difficulty: QuizDifficulty.medium,
      question: 'What is the main difference between card skimming and card trapping?',
      options: [
        'Skimming copies card data secretly; trapping physically keeps your card',
        'Skimming only happens online; trapping only happens in banks',
        'Trapping copies your PIN; skimming prints fake receipts',
        'There is no difference between the two',
      ],
      correctIndex: 0,
      explanation:
          'Skimmers clone card stripe data with overlays, while trapping uses sleeves or loops to retain the physical card.',
    ),
    QuizQuestion(
      id: 'm2',
      difficulty: QuizDifficulty.medium,
      question: 'Why are tiny pinhole cameras often hidden above ATM keypads?',
      options: [
        'To check lighting quality inside the booth',
        'To record your PIN digits as you type them',
        'To measure how many people stand in line',
        'To print digital receipts faster',
      ],
      correctIndex: 1,
      explanation:
          'Even if a booth is empty, miniature cameras in overhangs or brochure boxes can record your PIN unless you shield the pad.',
    ),
    QuizQuestion(
      id: 'm3',
      difficulty: QuizDifficulty.medium,
      question: 'What does a "cash-trapping" strip inside an ATM shutter do?',
      options: [
        'Speeds up cash dispensing',
        'Blocks notes from coming out so criminals collect them after you leave',
        'Automatically refunds failed withdrawals',
        'Cleans dust from the dispenser rollers',
      ],
      correctIndex: 1,
      explanation:
          'Fraudsters tape thin metal or plastic strips inside the shutter to trap cash until the user walks away.',
    ),
    QuizQuestion(
      id: 'm4',
      difficulty: QuizDifficulty.medium,
      question: 'A phone sticker pasted beside an ATM screen offers "Instant Refund Support". What should you do?',
      options: [
        'Call it and read out your SMS OTP',
        'Ignore it and use only your bank\'s official app or card-back helpline',
        'Send a photo of your card front and back',
        'Scan the QR code printed below it',
      ],
      correctIndex: 1,
      explanation:
          'Fake helpline stickers are a common scam to steal OTPs, PINs, or account access during failed withdrawals.',
    ),
    QuizQuestion(
      id: 'm5',
      difficulty: QuizDifficulty.medium,
      question: 'What is the safest way to withdraw cash if your bank supports it?',
      options: [
        'Using an isolated off-site ATM at midnight',
        'Cardless / contactless mobile app withdrawal at a branch ATM',
        'Giving your card to a relative to withdraw for you',
        'Using the oldest keypad you can find',
      ],
      correctIndex: 1,
      explanation:
          'Cardless or NFC contactless withdrawals avoid inserting your card into a reader, lowering skimming exposure.',
    ),
    QuizQuestion(
      id: 'm6',
      difficulty: QuizDifficulty.medium,
      question: 'If someone behind you keeps stepping left and right while you enter your PIN, they may be:',
      options: [
        'Adjusting the booth mirror',
        'Practicing shoulder surfing',
        'Running a bank maintenance check',
        'Waiting for a receipt printer',
      ],
      correctIndex: 1,
      explanation:
          'Shifting angles to peek past your shoulders is a classic shoulder-surfing attempt. Shield the pad or pause.',
    ),
    QuizQuestion(
      id: 'm7',
      difficulty: QuizDifficulty.medium,
      question: 'During a failed ATM debit (cash not received), what details should you record?',
      options: [
        'Your PIN and CVV inside a public note app',
        'Date, time, ATM ID/location, amount, and bank alert screenshot',
        'The stranger\'s name who offered help',
        'Only your card expiry date',
      ],
      correctIndex: 1,
      explanation:
          'Safe non-sensitive records — timestamp, ATM ID, amount, and alert — speed up reconciliation and bank disputes.',
    ),
    QuizQuestion(
      id: 'm8',
      difficulty: QuizDifficulty.medium,
      question: 'Which warning sign suggests a fake keypad overlay has been placed on an ATM?',
      options: [
        'Keys feel spongy, raised, or noticeably thicker than normal',
        'The screen welcomes you in two languages',
        'The booth door closes smoothly',
        'The receipt printer is out of paper',
      ],
      correctIndex: 0,
      explanation:
          'Counterfeit keypad overlays capture button presses and often sit higher or feel loose or spongy compared to factory pads.',
    ),
    QuizQuestion(
      id: 'm9',
      difficulty: QuizDifficulty.medium,
      question: 'You notice money dropped on the floor right after your ATM withdrawal completes. What is the safest response?',
      options: [
        'Leave your card in the slot while picking it up',
        'Secure your own card and cash first, staying aware of distraction scams',
        'Hand your card to the bystander pointing it out',
        'Count your withdrawn cash while bending down',
      ],
      correctIndex: 1,
      explanation:
          'Dropping cash near your feet is a classic distraction tactic used to swap cards or snatch dispensed notes.',
    ),
    QuizQuestion(
      id: 'm10',
      difficulty: QuizDifficulty.medium,
      question: 'When your account is debited for an incorrect lower cash amount, you should:',
      options: [
        'Count bills in front of the kiosk door for 5 minutes',
        'Discard the receipt so no one sees the shortfall',
        'Count cash safely away from the ATM, note the shortfall, and report the same day',
        'Re-enter your PIN three times to reset the balance',
      ],
      correctIndex: 2,
      explanation:
          'Keeping the receipt and reporting the exact shortfall promptly helps the bank reconcile against its ATM cash log.',
    ),
    QuizQuestion(
      id: 'm11',
      difficulty: QuizDifficulty.medium,
      question: 'Which information should you NEVER share on a phone call about an ATM problem?',
      options: [
        'Date of the failed transaction',
        'Your PIN, OTP, or CVV',
        'The ATM booth location',
        'The dispute reference number',
      ],
      correctIndex: 1,
      explanation:
          'Legitimate banks never ask for PINs, OTPs, or CVVs to reverse a failed withdrawal or process refunds.',
    ),
    QuizQuestion(
      id: 'm12',
      difficulty: QuizDifficulty.medium,
      question: 'Why should you keep your bank\'s official helpline saved on your phone?',
      options: [
        'So you never rely on potentially tampered stickers at an ATM',
        'So strangers can borrow your phone to dial it',
        'Because ATM receipts never list your bank name',
        'To share your OTP quickly',
      ],
      correctIndex: 0,
      explanation:
          'Dialing a pre-saved official number prevents falling for fake helpline sticker scams during stressful moments.',
    ),

    // ── HARD (12) ──────────────────────────────────────────────────────────
    QuizQuestion(
      id: 'h1',
      difficulty: QuizDifficulty.hard,
      question: 'Under RBI\'s TAT framework for failed ATM withdrawals (cash not dispensed), what is the maximum auto-reversal timeline?',
      options: [
        'T + 1 calendar day',
        'T + 5 calendar days',
        'T + 15 working days',
        'T + 30 calendar days',
      ],
      correctIndex: 1,
      explanation:
          'Under RBI/2019-20/67, banks must proactively auto-reverse failed ATM debits within T + 5 calendar days from the transaction date (T).',
    ),
    QuizQuestion(
      id: 'h2',
      difficulty: QuizDifficulty.hard,
      question: 'What delay compensation must a bank pay per day if a failed ATM reversal exceeds T + 5 calendar days?',
      options: [
        '₹25 per day upon written claim',
        '₹50 per day after 30 days',
        '₹100 per day credited suo motu (automatically)',
        '₹500 flat fee only after Ombudsman order',
      ],
      correctIndex: 2,
      explanation:
          'Banks must credit ₹100 per day of delay automatically (suo motu) without requiring the customer to file a separate compensation claim.',
    ),
    QuizQuestion(
      id: 'h3',
      difficulty: QuizDifficulty.hard,
      question: 'For a third-party breach causing an unauthorised electronic transaction, when does a customer have ZERO liability under RBI rules?',
      options: [
        'When reported within 3 working days of receiving the bank alert',
        'When reported within 30 working days',
        'Only if the loss exceeds ₹50,000',
        'Zero liability applies even if you shared your PIN willingly',
      ],
      correctIndex: 0,
      explanation:
          'Under RBI/2017-18/15, customers bear zero liability for third-party breaches reported within 3 working days of receiving the communication.',
    ),
    QuizQuestion(
      id: 'h4',
      difficulty: QuizDifficulty.hard,
      question: 'Which 24×7 helpline number in India should you call immediately to report financial cyber fraud?',
      options: [
        '1001',
        '1930',
        '1800-000',
        '1099',
      ],
      correctIndex: 1,
      explanation:
          'India\'s National Cyber Crime Helpline is 1930 (alongside the official portal https://cybercrime.gov.in).',
    ),
    QuizQuestion(
      id: 'h5',
      difficulty: QuizDifficulty.hard,
      question: 'If an Indian bank rejects your ATM complaint or fails to respond within 30 days, where can you escalate free of cost?',
      options: [
        'Any random social media comment section',
        'RBI Complaint Management System (https://cms.rbi.org.in)',
        'A third-party fee-charging recovery agent',
        'The ATM security guard',
      ],
      correctIndex: 1,
      explanation:
          'Unresolved complaints can be filed free of cost under the Reserve Bank – Integrated Ombudsman Scheme at https://cms.rbi.org.in.',
    ),
    QuizQuestion(
      id: 'h6',
      difficulty: QuizDifficulty.hard,
      question: 'If an unauthorised electronic transaction happens due to a customer\'s own negligence (such as sharing an OTP), who bears the loss?',
      options: [
        'The customer bears the loss until reporting it to the bank; subsequent losses after reporting fall on the bank',
        'The bank always reimburses 100% instantly without investigation',
        'The ATM manufacturer pays automatically',
        'Neither party — the transaction vanishes',
      ],
      correctIndex: 0,
      explanation:
          'Per RBI rules, losses due to customer negligence are borne by the customer until reported; losses occurring after reporting are borne by the bank.',
    ),
    QuizQuestion(
      id: 'h7',
      difficulty: QuizDifficulty.hard,
      question: 'In an unauthorised electronic banking transaction dispute, who generally bears the burden of proving customer negligence?',
      options: [
        'The customer',
        'The bank',
        'The local police station',
        'The mobile carrier',
      ],
      correctIndex: 1,
      explanation:
          'Under RBI/2017-18/15, the burden of proving customer negligence rests squarely on the bank.',
    ),
    QuizQuestion(
      id: 'h8',
      difficulty: QuizDifficulty.hard,
      question: 'When an unauthorised electronic transaction is reported between 4 and 7 working days of alert, how is customer liability handled?',
      options: [
        'Always unlimited regardless of account type',
        'Capped at RBI-specified tiers based on account/card category (e.g., ₹5,000 / ₹10,000 / ₹25,000)',
        'Determined by the ATM guard',
        'Always double the transaction value',
      ],
      correctIndex: 1,
      explanation:
          'For third-party breaches reported in 4–7 working days, RBI caps customer liability by account/card tier rather than leaving exposure uncapped.',
    ),
    QuizQuestion(
      id: 'h9',
      difficulty: QuizDifficulty.hard,
      question: 'Which rule typically determines customer liability when an unauthorised transaction is reported AFTER 7 working days?',
      options: [
        'The respective bank\'s Board-approved policy',
        'A flat ₹10 fee',
        'Mandatory automatic refund by RBI',
        'Cash-back reward points',
      ],
      correctIndex: 0,
      explanation:
          'Reporting beyond 7 working days is governed by each bank\'s Board-approved customer protection policy — highlighting why fast reporting matters.',
    ),
    QuizQuestion(
      id: 'h10',
      difficulty: QuizDifficulty.hard,
      question: 'What is the difference between general RBI customer rights and bank-specific policies?',
      options: [
        'There is no difference; every fee and limit is identical across banks',
        'RBI sets baseline protections (e.g., T+5, zero liability), while individual banks set specific withdrawal limits, charges, and escalation desks',
        'Bank policies override RBI safety directions',
        'RBI rules apply only to foreign banks',
      ],
      correctIndex: 1,
      explanation:
          'RBI mandates minimum customer protections across regulated banks; operational limits, fees, and internal channels vary by bank.',
    ),
    QuizQuestion(
      id: 'h11',
      difficulty: QuizDifficulty.hard,
      question: 'After receiving a report of an eligible unauthorised electronic transaction, within how many working days must the bank normally provide shadow reversal?',
      options: [
        'Within 10 working days',
        'Within 45 working days',
        'Within 180 calendar days',
        'Only after one full year',
      ],
      correctIndex: 0,
      explanation:
          'RBI directs banks to credit (shadow reversal) the disputed amount within 10 working days from notification while completing investigation within 90 days.',
    ),
    QuizQuestion(
      id: 'h12',
      difficulty: QuizDifficulty.hard,
      question: 'Which combination of actions is BEST immediately after spotting a suspected skimmer on an ATM you just used?',
      options: [
        'Wait until next month\'s statement to verify',
        'Freeze/block the card in your official bank app, change your PIN, monitor alerts, and report the ATM location to the bank',
        'Post your full card number online to warn others',
        'Pry the electronics off with your keys and take them home',
      ],
      correctIndex: 1,
      explanation:
          'Temporarily locking or blocking the card, updating your PIN, watching alerts, and reporting the booth protects your account safely.',
    ),
  ];

  /// Builds a randomised (or deterministic when [shuffle] is false) quiz session
  /// with shuffled question order and shuffled 4-option positions.
  static List<QuizSessionItem> buildSession({
    QuizDifficulty? difficulty,
    int? maxQuestions,
    bool shuffle = true,
    Random? random,
  }) {
    final rng = random ?? Random();
    final pool = difficulty == null
        ? List<QuizQuestion>.from(questions)
        : questions.where((q) => q.difficulty == difficulty).toList();

    if (shuffle) {
      pool.shuffle(rng);
    }

    final selected = maxQuestions != null && maxQuestions < pool.length
        ? pool.take(maxQuestions).toList()
        : pool;

    return selected.map((question) {
      if (!shuffle) {
        return QuizSessionItem(
          question: question,
          shuffledOptions: List<String>.from(question.options),
          correctOptionIndex: question.correctIndex,
        );
      }

      final indexed = List<int>.generate(question.options.length, (i) => i);
      indexed.shuffle(rng);
      final shuffledOptions = indexed.map((i) => question.options[i]).toList();
      final newCorrectIndex = indexed.indexOf(question.correctIndex);

      return QuizSessionItem(
        question: question,
        shuffledOptions: shuffledOptions,
        correctOptionIndex: newCorrectIndex,
      );
    }).toList();
  }
}
