import 'package:material_ui/material_ui.dart';

import '../models/checklist_item.dart';
import '../models/emergency_contact.dart';
import '../models/safety_tip.dart';

/// Offline curated ATM safety guidance for Cashora.
class SafetyData {
  SafetyData._();

  static const List<SafetyTip> tips = [
    SafetyTip(
      id: 'well-lit-atm',
      title: 'Choose well-lit, busy ATMs',
      summary:
          'Prefer machines inside bank branches or busy public areas with good lighting and visible cameras.',
      category: SafetyCategory.beforeVisit,
      icon: Icons.lightbulb_outline_rounded,
      isFeatured: true,
      steps: [
        'Use ATMs attached to bank branches or staffed indoor locations whenever possible.',
        'Avoid isolated machines at night or areas with blocked visibility.',
        'Have your card ready before walking up so you spend less time standing outside.',
      ],
    ),
    SafetyTip(
      id: 'shield-pin',
      title: 'Always shield your PIN pad',
      summary:
          'Use your free hand to cover the keypad every time you enter your PIN, even if no one seems close.',
      category: SafetyCategory.atMachine,
      icon: Icons.pin_outlined,
      isFeatured: true,
      steps: [
        'Stand close to the machine and angle your body slightly to block the view.',
        'Cup your non-typing hand directly over the keypad while entering your PIN.',
        'Remember hidden pinhole cameras can be placed above the screen or brochure rack.',
      ],
    ),
    SafetyTip(
      id: 'spot-skimmers',
      title: 'Check the card slot for skimmers',
      summary:
          'Look closely and gently wiggle the card reader before inserting your card to spot loose overlays.',
      category: SafetyCategory.cardSkimming,
      icon: Icons.credit_card_off_outlined,
      isFeatured: true,
      steps: [
        'Inspect the card slot for bulky, misaligned, or mismatched plastic attachments.',
        'Gently tug on the card reader bezel — a real reader is firmly secured.',
        'Check the keypad to ensure it does not sit unusually high or feel spongy.',
        'If anything looks suspicious, leave immediately and notify the bank.',
      ],
    ),
    SafetyTip(
      id: 'decline-strangers',
      title: 'Never accept help from strangers',
      summary:
          'Distraction scams often begin when someone offers unsolicited help after a card appears stuck.',
      category: SafetyCategory.cardSkimming,
      icon: Icons.no_accounts_outlined,
      steps: [
        'Keep your personal space and politely decline anyone offering to assist with the machine.',
        'Never re-enter your PIN while someone is watching or talking to you.',
        'If a stranger insists on helping, press Cancel, take your card, and step away.',
      ],
    ),
    SafetyTip(
      id: 'tap-to-withdraw',
      title: 'Use contactless ATM access when offered',
      summary:
          'Cardless or tap-to-withdraw options avoid physically inserting your card into a reader.',
      category: SafetyCategory.beforeVisit,
      icon: Icons.contactless_outlined,
      steps: [
        'Check if your bank supports NFC tap or one-time mobile app withdrawal codes.',
        'Verify you are using your official bank app before generating a withdrawal code.',
        'Log out of your banking app immediately after completing the withdrawal.',
      ],
    ),
    SafetyTip(
      id: 'secure-cash-fast',
      title: 'Put cash and card away before leaving',
      summary:
          'Never count cash openly in front of the machine; store your card and money safely first.',
      category: SafetyCategory.afterVisit,
      icon: Icons.account_balance_wallet_outlined,
      steps: [
        'Take your card, cash, and receipt quickly once the machine finishes.',
        'Place your card and money inside your pocket or bag before stepping away.',
        'Stay alert as you walk back to your vehicle or next destination.',
      ],
    ),
    SafetyTip(
      id: 'check-receipts',
      title: 'Shred receipts and monitor alerts',
      summary:
          'Enable instant SMS or app transaction alerts so you spot unauthorized charges right away.',
      category: SafetyCategory.afterVisit,
      icon: Icons.notifications_active_outlined,
      steps: [
        'Do not leave printed receipts inside the ATM trash bin.',
        'Turn on real-time push or SMS notifications for every withdrawal and purchase.',
        'Review your bank statement regularly and report unfamiliar activity immediately.',
      ],
    ),
    SafetyTip(
      id: 'cancel-button',
      title: 'Wait for the welcome screen',
      summary:
          'Always ensure your session ends completely so the next person cannot access your account.',
      category: SafetyCategory.atMachine,
      icon: Icons.logout_rounded,
      steps: [
        'Press No when asked if you want another transaction.',
        'Wait until the screen returns to the default welcome display before walking off.',
        'Double-check your hand to confirm you retrieved your card before leaving.',
      ],
    ),
  ];

  static const List<AtmChecklistItem> defaultChecklist = [
    // Before transaction
    AtmChecklistItem(
      id: 'chk-1',
      title: 'Lighting & surroundings look safe',
      subtitle: 'Well-lit area with no suspicious loitering nearby.',
      phase: ChecklistPhase.before,
    ),
    AtmChecklistItem(
      id: 'chk-2',
      title: 'Card slot & keypad look normal',
      subtitle: 'No loose overlays, tape, glue, or unusual attachments.',
      phase: ChecklistPhase.before,
    ),
    AtmChecklistItem(
      id: 'chk-3',
      title: 'No hidden cameras spotted',
      subtitle: 'Checked brochure holders and top overhang above the screen.',
      phase: ChecklistPhase.before,
    ),
    // During transaction
    AtmChecklistItem(
      id: 'chk-4',
      title: 'Card ready in hand',
      subtitle: 'Avoiding opening a wallet or purse in front of the machine.',
      phase: ChecklistPhase.during,
    ),
    AtmChecklistItem(
      id: 'chk-5',
      title: 'Shield PIN with free hand',
      subtitle: 'Keypad covered from overhead and shoulder-surfing angles.',
      phase: ChecklistPhase.during,
    ),
    AtmChecklistItem(
      id: 'chk-6',
      title: 'Stay focused & decline strangers',
      subtitle: 'Ignored distractions and never shared card or PIN details.',
      phase: ChecklistPhase.during,
    ),
    // After transaction
    AtmChecklistItem(
      id: 'chk-7',
      title: 'Session closed on welcome screen',
      subtitle: 'Pressed No for another transaction and waited for reset.',
      phase: ChecklistPhase.after,
    ),
    AtmChecklistItem(
      id: 'chk-8',
      title: 'Card, cash & receipt secured',
      subtitle: 'Tucked items away before stepping off without counting bills.',
      phase: ChecklistPhase.after,
    ),
    AtmChecklistItem(
      id: 'chk-9',
      title: 'Alerts checked & left calmly',
      subtitle: 'Verified SMS/app alert and stayed aware walking away.',
      phase: ChecklistPhase.after,
    ),
  ];

  static const List<EmergencyAction> emergencyActions = [
    EmergencyAction(
      id: 'card-stuck',
      title: 'Card retained or stuck',
      subtitle: 'Stay calm and do not let strangers try to help.',
      icon: Icons.credit_card_outlined,
      steps: [
        'Wait 60 seconds and press the Cancel button firmly.',
        'Do not accept help or share your PIN with anyone nearby.',
        'Freeze or block the card immediately inside your mobile banking app.',
        'Call the official number printed on the bank ATM sticker or website.',
      ],
    ),
    EmergencyAction(
      id: 'suspected-skimmer',
      title: 'Suspected skimmer or camera',
      subtitle: 'Stop the transaction and protect your account.',
      icon: Icons.visibility_off_outlined,
      steps: [
        'Do not insert your card or walk away leaving the session open.',
        'If you already used the ATM, temporarily lock your card and change your PIN.',
        'Report the ATM location and time directly to your bank.',
        'Monitor your transaction alerts closely for the next several days.',
      ],
    ),
    EmergencyAction(
      id: 'cash-not-dispensed',
      title: 'Cash not dispensed, account debited',
      subtitle: 'Keep records so your bank can reverse it quickly.',
      icon: Icons.money_off_csred_outlined,
      steps: [
        'Keep the printed receipt or take note of the ATM ID and exact timestamp.',
        'Verify the dispenser shutter is closed and no trapping strip is attached.',
        'File a dispute immediately using your bank app or customer support.',
        'Most failed ATM withdrawals are reversed automatically within a few business days.',
      ],
    ),
    EmergencyAction(
      id: 'unsafe-situation',
      title: 'Feeling unsafe at the ATM',
      subtitle: 'Your personal safety always comes first.',
      icon: Icons.emergency_outlined,
      steps: [
        'Leave the area immediately and head toward a staffed shop or busy street.',
        'Call local emergency services if you feel threatened or followed.',
        'Do not worry about the transaction — banks can lock cards later.',
      ],
    ),
  ];
}
