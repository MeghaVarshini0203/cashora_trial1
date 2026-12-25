import 'package:material_ui/material_ui.dart';

import '../models/fraud_topic.dart';

/// Offline curated Fraud Awareness library covering 7 key ATM threats.
class FraudData {
  FraudData._();

  static const List<FraudTopic> topics = [
    FraudTopic(
      id: 'card-skimming',
      title: 'Card Skimming',
      summary:
          'Hidden overlays attached to the card slot steal magnetic stripe data while you withdraw.',
      riskLevel: FraudRiskLevel.critical,
      icon: Icons.credit_card_off_outlined,
      explanation:
          'Card skimming happens when criminals fit a counterfeit reader directly over an ATM\'s real card slot. As you insert your card, the hidden skimmer copies the stripe data. Paired with a stolen PIN, thieves can clone your card and drain your account elsewhere.',
      warningSigns: [
        'Bulky, loose, or slightly misaligned plastic bezel around the card slot.',
        'Sticky residue, double-sided tape, or small scratches near the reader.',
        'Card feels unusually tight or resists smoothly sliding inside.',
        'Color or texture of the card reader does not match the rest of the ATM.',
      ],
      preventionTips: [
        'Gently wiggle the card slot before inserting — real bezels never move.',
        'Use bank branch ATMs monitored by staff and clear security cameras.',
        'Prefer contactless or cardless mobile withdrawals whenever offered.',
        'Enable instant SMS or push transaction alerts in your banking app.',
      ],
      exampleTitle: 'Real-world scenario',
      exampleScenario:
          'A commuter used an outdoor gas-station ATM with a slightly thicker green plastic slot. The overlay silently copied her card stripe while a tiny camera above the keypad captured her PIN, leading to unauthorized withdrawals hours later.',
    ),
    FraudTopic(
      id: 'card-trapping',
      title: 'Card Trapping',
      summary:
          'Physical sleeves or loops inside the slot jam your card so thieves can retrieve it after you leave.',
      riskLevel: FraudRiskLevel.high,
      icon: Icons.credit_card_outlined,
      explanation:
          'Unlike skimming (which copies card data), card trapping steals your actual physical card. Criminals slip a thin sleeve, bent strip, or tape device inside the slot. When your transaction ends, the machine fails to return your card, prompting you to leave it behind.',
      warningSigns: [
        'Card does not eject after the screen shows the transaction is finished.',
        'A tiny piece of clear film, tape, or thin metal sticking near the slot mouth.',
        'A bystander lingers nearby watching the machine closely.',
        'An ATM appears to jam cards repeatedly for consecutive users.',
      ],
      preventionTips: [
        'Never leave the ATM immediately — press Cancel and wait 60 seconds.',
        'Do not re-enter your PIN or accept advice from strangers claiming it "worked for them."',
        'Call your bank\'s official number from the app or card image to freeze the card on the spot.',
        'Inspect the slot opening briefly for visible tape or loose strips before inserting.',
      ],
      exampleTitle: 'Real-world scenario',
      exampleScenario:
          'After withdrawing cash, a traveler\'s card stayed stuck inside the reader. A "helpful" man suggested pressing his PIN button sequence and leaving to call the bank later. Once the traveler walked away, the man pulled a hidden sleeve containing the card right out.',
    ),
    FraudTopic(
      id: 'shoulder-surfing',
      title: 'Shoulder Surfing',
      summary:
          'Onlookers watch your keypad entry or screen balance from directly behind or beside you.',
      riskLevel: FraudRiskLevel.common,
      icon: Icons.visibility_outlined,
      explanation:
          'Shoulder surfing is one of the oldest yet most effective ATM thefts. Someone standing behind you in line, pretending to check their phone, or peeking from the side observes your PIN as you type it and watches how much cash you withdraw.',
      warningSigns: [
        'Someone standing closer than one arm\'s length while you use the ATM.',
        'A person behind you repeatedly shifting left or right to see past your shoulders.',
        'Someone holding a phone camera angled toward the ATM keypad.',
        'Unnecessary conversation distracting you while you enter digits.',
      ],
      preventionTips: [
        'Always cup your non-typing hand over the keypad when entering your PIN.',
        'Stand close to the machine and angle your body to block direct sightlines.',
        'Use the ATM\'s convex mirror to glance behind you before starting.',
        'Ask anyone standing too close to politely step back behind the privacy line.',
      ],
      exampleTitle: 'Real-world scenario',
      exampleScenario:
          'A student typed her PIN without shielding the pad while a stranger behind her pretended to text. He memorized all four digits and used a distraction minutes later to lift her wallet.',
    ),
    FraudTopic(
      id: 'fake-assistance',
      title: 'Fake Assistance',
      summary:
          'Scammers pretend to be friendly bystanders or staff to watch your PIN or swap your card.',
      riskLevel: FraudRiskLevel.high,
      icon: Icons.no_accounts_outlined,
      explanation:
          'Fake assistance scams exploit kindness and urgency. Criminals approach right when an ATM lags, jams, or displays an unfamiliar prompt, offering quick help. During the confusion, they glimpse your PIN, distract you, or swap your real debit card for an expired lookalike.',
      warningSigns: [
        'Unsolicited offers to "fix" a slow or stuck transaction.',
        'Anyone claiming to be an undercover bank technician without official ID inside a branch.',
        'A stranger urging you to "try pressing your PIN again while I check the screen."',
        'Someone tapping your shoulder or dropping cash near your feet to divert your eyes.',
      ],
      preventionTips: [
        'Firmly say "No, thank you" and guard your personal space.',
        'Never allow anyone else to touch the keypad or hold your card.',
        'If cash or a card gets stuck, step inside the bank branch or call the official helpline.',
        'Double-check the name on your card after any unexpected interruption.',
      ],
      exampleTitle: 'Real-world scenario',
      exampleScenario:
          'When a kiosk briefly froze, a well-dressed stranger stepped in offering to press a "reset combo" and subtly swapped the customer\'s card for an identical expired card from the same bank.',
    ),
    FraudTopic(
      id: 'pin-theft',
      title: 'PIN Theft',
      summary:
          'Criminals capture your 4-digit PIN using pinhole cameras, fake keypad overlays, or phishing.',
      riskLevel: FraudRiskLevel.critical,
      icon: Icons.pin_outlined,
      explanation:
          'PIN theft pairs effortlessly with skimming and card theft. Scammers install tiny wireless cameras in brochure racks or overhead trim, place thin pressure-sensitive overlays over genuine keypads, or send fake SMS messages asking you to "verify" your PIN.',
      warningSigns: [
        'Keypad feels unusually spongy, raised, loose, or tilted on one side.',
        'Small pinhole or glossy dot in the overhead bezel, brochure box, or side panel.',
        'Unsolicited SMS, phone call, or email asking for your ATM PIN.',
        'Written prompts taped beside the screen instructing you to re-enter your PIN.',
      ],
      preventionTips: [
        'Cover the keypad completely with your free hand every single time.',
        'Press Cancel and switch machines if the keypad feels thick or unresponsive.',
        'Remember: real banks never ask for your PIN by phone, text, email, or sticker.',
        'Change your PIN immediately if you suspect it was seen or entered on a tampered keypad.',
      ],
      exampleTitle: 'Real-world scenario',
      exampleScenario:
          'A tiny black plastic bar glued under the ATM\'s top light strip housed a battery-powered camera aimed straight down at the keypad. Only users who shielded their hand remained protected.',
    ),
    FraudTopic(
      id: 'suspicious-devices',
      title: 'Suspicious Devices',
      summary:
          'Foreign attachments like cash-trapping forks, fake strips, or hidden battery packs mounted on an ATM.',
      riskLevel: FraudRiskLevel.high,
      icon: Icons.devices_other_outlined,
      explanation:
          'Modern ATM tampering uses more than card skimmers. Cash-trapping strips block dispensed bills inside the shutter, fake "out of service" covers hide sensors, and extra camera bars blend into factory paint. A quick visual check helps you walk away safely.',
      warningSigns: [
        'Cash dispenser flap looks bent, taped, glued, or slightly propped open.',
        'Unmatched plastic plates, dangling wires, or loose trim anywhere on the fascia.',
        'Handwritten notes or stickers covering official bank logos or support numbers.',
        'Brochure holders mounted unusually close and angled directly toward the keypad.',
      ],
      preventionTips: [
        'Spend five seconds visually scanning the card slot, keypad, shutter, and top overhang.',
        'Avoid pulling aggressively on unknown electronics — simply leave and report the ATM.',
        'Take note of the ATM location and ID number to report safely to the bank.',
        'Never scan unknown QR stickers slapped onto an ATM frame.',
      ],
      exampleTitle: 'Real-world scenario',
      exampleScenario:
          'A thin painted metal strip taped inside the cash shutter trapped dispensed notes inside. When the customer left thinking the machine was out of cash, the fraudster lifted the strip and took the bills.',
    ),
    FraudTopic(
      id: 'atm-scams',
      title: 'ATM Scams',
      summary:
          'Broader fraud tactics including fake helpline stickers, QR phishing, and distraction thefts.',
      riskLevel: FraudRiskLevel.common,
      icon: Icons.report_problem_outlined,
      explanation:
          'ATM scams trick users before or after the machine interaction. Common schemes include pasting fake customer-care stickers over real bank numbers, claiming a machine double-debited your account and asking for OTPs, or sending fake QR codes for "instant refunds."',
      warningSigns: [
        'Paper sticker with a helpline number pasted neatly over the official printed decal.',
        'Caller asking for your OTP, CVV, PIN, or remote-access app to reverse an ATM failure.',
        'Urgent claims that your card will be blocked unless you read back a text code.',
        'Strangers pointing out dropped money right after cash dispenses.',
      ],
      preventionTips: [
        'Always dial the official support number from your bank\'s verified app or card back.',
        'Never share OTPs, CVVs, or PINs — bank staff never need them to process reversals.',
        'Most failed ATM debits auto-reverse within a few business days; file disputes in-app.',
        'Keep your eyes on your card and cash first, even if someone tries to get your attention.',
      ],
      exampleTitle: 'Real-world scenario',
      exampleScenario:
          'When cash failed to dispense, a customer called a phone sticker pasted beside the screen. The fake agent asked her to read an SMS OTP "to release the refund," draining her balance within minutes.',
    ),
  ];
}
