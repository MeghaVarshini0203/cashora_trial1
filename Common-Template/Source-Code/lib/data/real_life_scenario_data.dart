import 'package:material_ui/material_ui.dart';

import '../models/real_life_scenario.dart';

/// Curated offline real-life ATM safety scenarios.
class RealLifeScenarioData {
  RealLifeScenarioData._();

  static const List<RealLifeScenario> scenarios = [
    RealLifeScenario(
      id: 'sc-1',
      category: 'Suspicious People',
      title: 'Loitering Inside the Booth',
      situation:
          'You walk up to an ATM at 9 PM and notice two people standing inside the booth without using the machine, glancing at the door as you approach.',
      icon: Icons.groups_outlined,
      options: [
        'Walk in quickly and withdraw your cash before they notice',
        'Leave immediately and choose a well-lit, busy bank branch ATM',
        'Ask them to move aside while you open your wallet',
        'Stand right next to them and shield only half the keypad',
      ],
      correctIndex: 1,
      explanation:
          'Trust your instincts. If a booth feels uncomfortable or people are loitering inside, step away immediately and pick a safer, staffed, or well-lit ATM.',
    ),
    RealLifeScenario(
      id: 'sc-2',
      category: 'Retained Card',
      title: 'Card Stuck After Withdrawal',
      situation:
          'Your cash dispensed fine, but the ATM screen froze and your card did not come back out. A line is forming behind you.',
      icon: Icons.credit_card_outlined,
      options: [
        'Walk away and call the bank tomorrow morning',
        'Ask the next person in line to press buttons for you',
        'Press Cancel, wait 60 seconds, decline help, and freeze the card in your bank app',
        'Try pulling the slot bezel loose with your keys',
      ],
      correctIndex: 2,
      explanation:
          'Never abandon a retained card unprotected. Wait briefly for Cancel, keep bystanders away, and immediately freeze/block the card in your official banking app.',
    ),
    RealLifeScenario(
      id: 'sc-3',
      category: 'Failed Transaction',
      title: 'Debited Without Cash',
      situation:
          'You requested ₹4,000. The machine whirred loudly, showed "Unable to dispense cash", and you received an SMS saying ₹4,000 was debited.',
      icon: Icons.money_off_csred_outlined,
      options: [
        'Call the handwritten phone number taped beside the screen',
        'Keep the alert & ATM ID, check the shutter, and track T+5 auto-reversal or file an official in-app dispute',
        'Share your OTP with someone offering an instant refund',
        'Retry the same withdrawal five more times immediately',
      ],
      correctIndex: 1,
      explanation:
          'Under RBI norms, failed ATM debits must auto-reverse within T+5 calendar days (or earn ₹100/day delay compensation). Use only official bank channels and save the ATM ID.',
    ),
    RealLifeScenario(
      id: 'sc-4',
      category: 'Unexpected Assistance',
      title: 'The "Helpful" Stranger',
      situation:
          'Right as the ATM pauses on "Processing", a polite man steps beside you and says: "That happened to me! Press your PIN twice and I\'ll tap Cancel."',
      icon: Icons.no_accounts_outlined,
      options: [
        'Politely thank him and let him press Cancel',
        'Re-enter your PIN while looking at him',
        'Firmly decline, shield the keypad, handle it yourself, and contact your bank if needed',
        'Hand him your card so he can align the chip',
      ],
      correctIndex: 2,
      explanation:
          'Fake assistance scams rely on social pressure to steal your PIN or swap your card during a momentary distraction. Never accept unsolicited help at an ATM.',
    ),
    RealLifeScenario(
      id: 'sc-5',
      category: 'Suspicious People',
      title: 'Shoulder Surfing in Queue',
      situation:
          'While typing your withdrawal amount, you notice in the ATM mirror that the person behind you stepped past the privacy line and angled their phone toward the keypad.',
      icon: Icons.visibility_outlined,
      options: [
        'Continue typing without changing your posture',
        'Cancel the session, retrieve your card, and politely ask them to step back or leave',
        'Read your PIN aloud to show you are confident',
        'Ignore the mirror and look down only',
      ],
      correctIndex: 1,
      explanation:
          'If someone invades your privacy or points a camera toward the keypad, cancel safely, take your card, and protect your PIN before continuing.',
    ),
    RealLifeScenario(
      id: 'sc-6',
      category: 'Unexpected Assistance',
      title: 'Dropped Money Distraction',
      situation:
          'The moment your cash slot opens, a bystander taps your shoulder saying, "Excuse me, you dropped a ₹500 note behind you!"',
      icon: Icons.warning_amber_rounded,
      options: [
        'Turn completely away while your card and cash are still exposed',
        'Secure your card and dispensed cash into your pocket first before glancing around',
        'Ask the bystander to hold your card while you check the floor',
        'Leave your session open and walk over to the corner',
      ],
      correctIndex: 1,
      explanation:
          'Distraction tricks happen right as cash or cards appear. Always take and secure your own card and money first, close your session, and stay alert.',
    ),
  ];
}
