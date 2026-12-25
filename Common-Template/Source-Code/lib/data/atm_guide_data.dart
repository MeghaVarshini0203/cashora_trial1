import 'package:material_ui/material_ui.dart';

import '../models/atm_guide_module.dart';

/// Offline curated 5-stage ATM Safety Guide learning modules for Cashora.
class AtmGuideData {
  AtmGuideData._();

  static const List<AtmGuideModule> modules = [
    AtmGuideModule(
      id: 'before-entering',
      stageNumber: 1,
      title: 'Before Entering an ATM',
      shortTitle: 'Before Entering',
      summary:
          'Plan your visit, pick well-lit bank locations, and prepare your card before walking up.',
      readTime: '2 min read',
      primaryIcon: Icons.door_front_door_outlined,
      accentIconLeft: Icons.light_mode_outlined,
      accentIconRight: Icons.credit_card_outlined,
      explanation:
          'Most ATM safety starts before you even touch the keypad. Choosing a visible, well-maintained machine attached to a staffed bank branch dramatically reduces both tampering risks and personal safety threats. Having your card ready minimizes the time you spend distracted near the door.',
      examples: [
        GuideExample(
          title: 'Safe habit',
          scenario:
              'You stop at a bank branch ATM during daylight, hold your card in your pocket ready to go, and glance inside the booth before entering.',
          isSafe: true,
        ),
        GuideExample(
          title: 'Watch out',
          scenario:
              'Stopping at an isolated, dim kiosk late at night and opening your purse in front of the entrance to search for your card.',
          isSafe: false,
        ),
      ],
      practicalTips: [
        'Favor ATMs inside bank lobbies, malls, or busy streets with clear sightlines.',
        'Avoid machines with broken lights, scratched screens, or out-of-order stickers.',
        'Take your debit card out before approaching so you do not open your wallet at the machine.',
        'Consider using cardless mobile app withdrawal if your bank supports it.',
        'If using an ATM at night, bring a trusted friend whenever possible.',
      ],
    ),
    AtmGuideModule(
      id: 'surroundings',
      stageNumber: 2,
      title: 'Checking Your Surroundings',
      shortTitle: 'Surroundings',
      summary:
          'Scan the area for loiterers, blocked sightlines, hidden cameras, and card slot tampering.',
      readTime: '2 min read',
      primaryIcon: Icons.visibility_outlined,
      accentIconLeft: Icons.videocam_off_outlined,
      accentIconRight: Icons.radar_rounded,
      explanation:
          'Awareness keeps you firmly in control. Before starting any transaction, take five calm seconds to scan behind you, around the booth, and across the front face of the ATM. Fraudsters rely on rushed users who miss loose overlays or small pinhole cameras tucked into brochure racks.',
      examples: [
        GuideExample(
          title: 'Safe habit',
          scenario:
              'Before inserting your card, you check the ATM mirror, confirm no one is standing too close, and gently wiggle the card slot bezel.',
          isSafe: true,
        ),
        GuideExample(
          title: 'Watch out',
          scenario:
              'Rushing straight up to the screen while someone stands right behind you peering over your shoulder.',
          isSafe: false,
        ),
      ],
      practicalTips: [
        'Look behind and beside you using the convex mirror mounted on most ATMs.',
        'Wait outside or cancel your visit if someone is loitering unusually close to the booth.',
        'Gently tug on the card reader slot — genuine readers are completely solid and flush.',
        'Scan above the screen and brochure holders for tiny pinholes or taped objects.',
        'Trust your instincts: if a location feels uncomfortable, leave and choose another ATM.',
      ],
    ),
    AtmGuideModule(
      id: 'pin-protection',
      stageNumber: 3,
      title: 'PIN Protection',
      shortTitle: 'PIN Protection',
      summary:
          'Shield the keypad from onlookers and hidden cameras every single time you enter your PIN.',
      readTime: '2 min read',
      primaryIcon: Icons.pin_outlined,
      accentIconLeft: Icons.back_hand_outlined,
      accentIconRight: Icons.lock_outline_rounded,
      explanation:
          'Your PIN is the key that turns a stolen card number into stolen cash. Even when a booth looks completely empty, miniature overhead cameras can capture keypad presses clearly. Always shielding the keypad builds an automatic habit that protects you anywhere.',
      examples: [
        GuideExample(
          title: 'Safe habit',
          scenario:
              'You stand directly in front of the ATM, cup your free hand close over the keypad, and type your PIN without announcing or glancing away.',
          isSafe: true,
        ),
        GuideExample(
          title: 'Watch out',
          scenario:
              'Writing your PIN on a sticky note inside your wallet, or using your birthday or repeated digits like 1234.',
          isSafe: false,
        ),
      ],
      practicalTips: [
        'Always cup your non-typing hand over the keypad as a shield from top and side views.',
        'Stand close to the machine and angle your shoulders slightly to block onlookers.',
        'Never save your PIN on paper in your wallet, phone notes, or email.',
        'Avoid easy-to-guess numbers such as birthdays, phone suffixes, or sequential digits.',
        'If anyone tells you to re-enter your PIN to "fix" an error, cancel and walk away.',
      ],
    ),
    AtmGuideModule(
      id: 'safe-transactions',
      stageNumber: 4,
      title: 'Safe Transactions',
      shortTitle: 'Safe Transactions',
      summary:
          'Stay focused during withdrawals, decline unsolicited help, and watch for abnormal machine behavior.',
      readTime: '3 min read',
      primaryIcon: Icons.atm_outlined,
      accentIconLeft: Icons.no_accounts_outlined,
      accentIconRight: Icons.touch_app_outlined,
      explanation:
          'Distraction is a scammer\'s favorite tool. During a transaction, keep your eyes on the screen and slot, ignore strangers offering advice, and watch for odd delays such as a screen freezing or cash not coming out when the machine hums normally.',
      examples: [
        GuideExample(
          title: 'Safe habit',
          scenario:
              'When your card pauses briefly, you stay focused, press Cancel firmly, wait for the card slot, and contact your bank directly without involving bystanders.',
          isSafe: true,
        ),
        GuideExample(
          title: 'Watch out',
          scenario:
              'Letting a stranger who tapped your shoulder press buttons on the ATM while pretending to help clear an error.',
          isSafe: false,
        ),
      ],
      practicalTips: [
        'Politely decline any help from strangers — banks never station random helpers at ATMs.',
        'Do not take phone calls or read texts while completing a withdrawal.',
        'Inspect the cash dispenser shutter before leaving if money does not appear as expected.',
        'Check your requested withdrawal amount carefully before confirming on screen.',
        'Keep the bank\'s official helpline saved in your phone in case a card is retained.',
      ],
    ),
    AtmGuideModule(
      id: 'leaving-safety',
      stageNumber: 5,
      title: 'Leaving Safely',
      shortTitle: 'Leaving Safety',
      summary:
          'Close your session, stow cash and card discreetly, discard receipts wisely, and stay alert.',
      readTime: '2 min read',
      primaryIcon: Icons.directions_walk_rounded,
      accentIconLeft: Icons.receipt_long_outlined,
      accentIconRight: Icons.notifications_active_outlined,
      explanation:
          'Many incidents happen in the final ten seconds after cash appears. Leaving a session open lets the next person access your account, and counting bills in front of the machine draws unwanted attention. Finish calmly, secure your items first, and stay aware as you depart.',
      examples: [
        GuideExample(
          title: 'Safe habit',
          scenario:
              'You wait for the welcome screen, slip your card and cash directly into your pocket, fold your receipt to keep, and walk steadily to a busy area.',
          isSafe: true,
        ),
        GuideExample(
          title: 'Watch out',
          scenario:
              'Walking away immediately after grabbing cash while leaving your card in the slot or fanning bills out in the open parking lot.',
          isSafe: false,
        ),
      ],
      practicalTips: [
        'Always press No to another transaction and wait for the default welcome screen.',
        'Confirm your card is back in your hand before stepping away from the machine.',
        'Store cash inside a pocket or bag immediately — count it later in a private, safe place.',
        'Take your receipt home and shred it, or choose no-receipt / digital alerts.',
        'Enable instant SMS or push notifications and glance around as you leave the booth.',
      ],
    ),
  ];
}
