import '../models/daily_challenge.dart';

/// Daily rotating ATM safety questions, practical tasks, and reward milestones.
class DailyChallengeData {
  DailyChallengeData._();

  static const int dailyBonusPoints = 30;

  static const List<DailyChallengeItem> questionPool = [
    DailyChallengeItem(
      id: 'dq-1',
      title: 'Daily Check-In Question',
      description:
          'You notice a thin piece of clear plastic sticking out of an ATM card slot. What is the safest action?',
      points: 20,
      isQuestion: true,
      options: [
        'Pull it out with your fingernails',
        'Do not insert your card; leave and report it to the bank',
        'Insert your card slowly past it',
        'Ask a bystander to hold it open',
      ],
      correctOptionIndex: 1,
      explanation:
          'Clear plastic strips inside a slot may be a card-trapping device. Never insert your card into a tampered reader.',
    ),
    DailyChallengeItem(
      id: 'dq-2',
      title: 'Daily Check-In Question',
      description:
          'Under RBI rules, if a failed ATM withdrawal is not reversed within T+5 calendar days, what happens?',
      points: 20,
      isQuestion: true,
      options: [
        'You must pay a bank penalty',
        'The bank must pay ₹100 per day delay compensation automatically',
        'You must wait 90 days before asking',
        'Nothing applies to ATM debits',
      ],
      correctOptionIndex: 1,
      explanation:
          'Banks must reverse failed ATM debits within T+5 calendar days or credit ₹100/day delay compensation suo motu.',
    ),
    DailyChallengeItem(
      id: 'dq-3',
      title: 'Daily Check-In Question',
      description:
          'When entering your PIN inside an empty ATM booth, should you still cover the keypad?',
      points: 20,
      isQuestion: true,
      options: [
        'No, only when someone is behind you',
        'Yes, hidden overhead cameras can still record your entry',
        'Only during nighttime visits',
        'Only when withdrawing large sums',
      ],
      correctOptionIndex: 1,
      explanation:
          'Pinhole cameras hidden above the screen or in brochure holders work even when the booth looks empty.',
    ),
    DailyChallengeItem(
      id: 'dq-4',
      title: 'Daily Check-In Question',
      description:
          'Which helpline number in India should you dial immediately for financial cyber fraud?',
      points: 20,
      isQuestion: true,
      options: ['1930', '1009', '1800-99', '1414'],
      correctOptionIndex: 0,
      explanation:
          'India\'s 24×7 National Cyber Crime Helpline is 1930, paired with https://cybercrime.gov.in.',
    ),
    DailyChallengeItem(
      id: 'dq-5',
      title: 'Daily Check-In Question',
      description:
          'What is the first thing to check before walking away from an ATM after taking cash?',
      points: 20,
      isQuestion: true,
      options: [
        'Count bills carefully in front of the door',
        'Confirm your card is back in hand and the screen returned to welcome',
        'Throw the receipt inside the booth bin',
        'Leave your session open for the next user',
      ],
      correctOptionIndex: 1,
      explanation:
          'Closing your session and retrieving your card immediately prevents account misuse and theft.',
    ),
    DailyChallengeItem(
      id: 'dq-6',
      title: 'Daily Check-In Question',
      description:
          'A friendly stranger offers to press a "reset combo" on a frozen ATM. You should:',
      points: 20,
      isQuestion: true,
      options: [
        'Let them try once',
        'Share your PIN so they can cancel',
        'Politely decline and call your bank\'s official helpline',
        'Step outside while they fix it',
      ],
      correctOptionIndex: 2,
      explanation:
          'Unsolicited assistance is a common card-swap and PIN-theft scam tactic.',
    ),
    DailyChallengeItem(
      id: 'dq-7',
      title: 'Daily Check-In Question',
      description:
          'How quickly should you report an unauthorised debit caused by a third-party breach to keep zero liability?',
      points: 20,
      isQuestion: true,
      options: [
        'Within 3 working days of receiving the alert',
        'Within 30 working days',
        'Within 6 months',
        'On your next branch visit',
      ],
      correctOptionIndex: 0,
      explanation:
          'Reporting within 3 working days of receiving the bank alert preserves zero customer liability under RBI/2017-18/15.',
    ),
  ];

  static const List<DailyChallengeItem> taskPool = [
    DailyChallengeItem(
      id: 'dt-1',
      title: 'Save Official Bank Helpline',
      description:
          'Verify your bank\'s 24×7 helpline from its official app or card back and save it in your phone contacts.',
      points: 15,
      isQuestion: false,
    ),
    DailyChallengeItem(
      id: 'dt-2',
      title: 'Check Transaction Alert Settings',
      description:
          'Confirm instant SMS and push notifications are turned on in your banking app for ATM withdrawals.',
      points: 15,
      isQuestion: false,
    ),
    DailyChallengeItem(
      id: 'dt-3',
      title: 'Practice PIN Shielding',
      description:
          'Build muscle memory: cup your non-typing hand over the keypad whenever entering digits.',
      points: 15,
      isQuestion: false,
    ),
    DailyChallengeItem(
      id: 'dt-4',
      title: 'Review Your Daily ATM Limit',
      description:
          'Check your card\'s daily ATM cash limit in your bank app and keep it no higher than you genuinely need.',
      points: 15,
      isQuestion: false,
    ),
    DailyChallengeItem(
      id: 'dt-5',
      title: 'Read One ATM Safety Habit',
      description:
          'Open the Learn tab and revisit one safety guide stage to keep your instincts sharp.',
      points: 15,
      isQuestion: false,
    ),
    DailyChallengeItem(
      id: 'dt-6',
      title: 'Audit Wallet PIN Safety',
      description:
          'Ensure no written PINs, sticky notes, or passwords are stored inside your wallet or phone notes.',
      points: 15,
      isQuestion: false,
    ),
  ];

  static const List<ChallengeReward> rewards = [
    ChallengeReward(
      id: 'r-starter',
      title: 'Safety Starter',
      requirement: 'Earn 20 challenge points',
      requiredPoints: 20,
      requiredStreak: 0,
    ),
    ChallengeReward(
      id: 'r-streak-3',
      title: '3-Day Vigilance Streak',
      requirement: 'Complete daily challenges 3 days in a row',
      requiredPoints: 0,
      requiredStreak: 3,
    ),
    ChallengeReward(
      id: 'r-guardian',
      title: 'ATM Guardian',
      requirement: 'Earn 100 challenge points',
      requiredPoints: 100,
      requiredStreak: 0,
    ),
    ChallengeReward(
      id: 'r-streak-7',
      title: '7-Day Safety Champion',
      requirement: 'Complete daily challenges 7 days in a row',
      requiredPoints: 0,
      requiredStreak: 7,
    ),
  ];

  static DailyChallengeItem questionForDate(DateTime date) {
    final dayIndex = date.difference(DateTime(date.year, 1, 1)).inDays.abs();
    return questionPool[dayIndex % questionPool.length];
  }

  static List<DailyChallengeItem> tasksForDate(DateTime date) {
    final dayIndex = date.difference(DateTime(date.year, 1, 1)).inDays.abs();
    final first = taskPool[dayIndex % taskPool.length];
    final second = taskPool[(dayIndex + 1) % taskPool.length];
    return <DailyChallengeItem>[first, second];
  }
}
