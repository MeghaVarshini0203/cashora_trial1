import 'package:material_ui/material_ui.dart';

import '../models/banking_right.dart';

/// Verified Indian banking customer rights, responsibilities, RBI ATM rules,
/// and official source links.
class BankingRightsData {
  BankingRightsData._();

  static const String scopeDisclaimer =
      'Items tagged "RBI / General Rule" reflect Reserve Bank of India frameworks across regulated Indian banks. Items tagged "Bank-Specific Policy" vary by bank — always verify exact limits, fees, and internal deadlines with your own bank.';

  static const List<BankingRightItem> customerRights = [
    BankingRightItem(
      title: 'Right to Fair Treatment',
      description:
          'Both customers and banks must behave courteously. You cannot be unfairly discriminated against when accessing standard banking services.',
      scope: PolicyScope.rbiRule,
      icon: Icons.balance_outlined,
      reference: 'RBI Charter of Customer Rights',
    ),
    BankingRightItem(
      title: 'Right to Transparency & Honest Dealing',
      description:
          'ATM usage charges, daily limits, reversal timelines, and dispute terms must be clearly communicated in plain language.',
      scope: PolicyScope.rbiRule,
      icon: Icons.visibility_outlined,
      reference: 'RBI Charter of Customer Rights',
    ),
    BankingRightItem(
      title: 'Right to Privacy',
      description:
          'Your personal and account information must remain confidential unless disclosure is mandated by law or consented to by you.',
      scope: PolicyScope.rbiRule,
      icon: Icons.lock_outline_rounded,
      reference: 'RBI Charter of Customer Rights',
    ),
    BankingRightItem(
      title: 'Right to Grievance Redress & Compensation',
      description:
          'You have the right to fair, timely complaint resolution and compensation for bank lapses or delayed failed-ATM reversals.',
      scope: PolicyScope.rbiRule,
      icon: Icons.gavel_outlined,
      reference: 'RBI Integrated Ombudsman Scheme',
    ),
    BankingRightItem(
      title: 'Right to Suitability',
      description:
          'Products and services offered should match your needs, financial profile, and understanding.',
      scope: PolicyScope.rbiRule,
      icon: Icons.check_circle_outline_rounded,
      reference: 'RBI Charter of Customer Rights',
    ),
  ];

  static const List<BankingRightItem> responsibilities = [
    BankingRightItem(
      title: 'Protect PIN, OTP, CVV & Passwords',
      description:
          'Never share credentials with anyone — including callers claiming to be bank staff or fraud investigators.',
      scope: PolicyScope.rbiRule,
      icon: Icons.pin_outlined,
    ),
    BankingRightItem(
      title: 'Keep Mobile Number & Email Updated',
      description:
          'Mandatory SMS/email alerts are essential to detect unauthorised debits quickly and preserve zero/limited liability protection.',
      scope: PolicyScope.rbiRule,
      icon: Icons.notifications_active_outlined,
    ),
    BankingRightItem(
      title: 'Report Suspicious Activity Promptly',
      description:
          'Notify your bank immediately if your card is lost, stuck, skimmed, or debited without your consent.',
      scope: PolicyScope.rbiRule,
      icon: Icons.timer_outlined,
    ),
    BankingRightItem(
      title: 'Review Card Limits & ATM Channels',
      description:
          'Daily ATM withdrawal caps, international usage toggles, and replacement fees are controlled by your individual bank\'s settings.',
      scope: PolicyScope.bankSpecific,
      icon: Icons.tune_rounded,
    ),
  ];

  static const List<BankingRightItem> atmAndFraudRules = [
    BankingRightItem(
      title: 'Failed ATM Withdrawal: T+5 Auto-Reversal',
      description:
          'When your account is debited but cash is not dispensed (not due to customer fault), your bank must reverse the amount automatically within T + 5 calendar days (T = transaction date).',
      scope: PolicyScope.rbiRule,
      icon: Icons.sync_rounded,
      reference: 'RBI/2019-20/67 (TAT Framework)',
    ),
    BankingRightItem(
      title: '₹100 Per Day Delay Compensation',
      description:
          'If the failed ATM reversal goes past T + 5 calendar days, the bank must pay ₹100 per day of delay suo motu (automatically, without requiring you to file a claim).',
      scope: PolicyScope.rbiRule,
      icon: Icons.currency_rupee_rounded,
      reference: 'RBI/2019-20/67 (TAT Framework)',
    ),
    BankingRightItem(
      title: 'Zero Liability (Bank Fault or 3 Working Days)',
      description:
          'You bear zero loss for unauthorised electronic transactions caused by bank/system deficiency, or a third-party breach reported within 3 working days of receiving the alert.',
      scope: PolicyScope.rbiRule,
      icon: Icons.verified_user_outlined,
      reference: 'RBI/2017-18/15',
    ),
    BankingRightItem(
      title: 'Limited Liability (4 to 7 Working Days)',
      description:
          'For third-party breaches reported within 4–7 working days, maximum customer liability is capped by RBI based on account/card tier (₹5,000 / ₹10,000 / ₹25,000 depending on category).',
      scope: PolicyScope.rbiRule,
      icon: Icons.shield_outlined,
      reference: 'RBI/2017-18/15',
    ),
    BankingRightItem(
      title: 'Reporting After 7 Working Days',
      description:
          'If an unauthorised electronic transaction is reported beyond 7 working days, customer liability is determined by your bank\'s Board-approved policy.',
      scope: PolicyScope.bankSpecific,
      icon: Icons.policy_outlined,
      reference: 'Bank Board-Approved Policy',
    ),
    BankingRightItem(
      title: 'Shadow Reversal & Burden of Proof',
      description:
          'Banks generally bear the burden of proving customer negligence, and must provide shadow credit within 10 working days while resolving disputes (outer limit 90 days).',
      scope: PolicyScope.rbiRule,
      icon: Icons.fact_check_outlined,
      reference: 'RBI/2017-18/15',
    ),
    BankingRightItem(
      title: 'Internal Escalation Contacts & Card Charges',
      description:
          'Dedicated 24/7 toll-free numbers, branch grievance desks, Nodal Officer emails, and card-reissuance charges vary by each bank.',
      scope: PolicyScope.bankSpecific,
      icon: Icons.account_balance_outlined,
    ),
  ];

  static const List<String> escalationSteps = [
    'Step 1 — Contact your bank first using its official app, website, branch desk, or card-back helpline. Always save the complaint reference number.',
    'Step 2 — For financial cyber fraud, immediately call the 24×7 National Cyber Crime Helpline 1930 and file a complaint at cybercrime.gov.in.',
    'Step 3 — If your bank rejects your complaint or fails to reply within 30 days, escalate free of cost to the RBI Integrated Ombudsman via cms.rbi.org.in.',
  ];

  static const List<OfficialSourceLink> officialSources = [
    OfficialSourceLink(
      title: 'RBI Complaint Management System (CMS)',
      subtitle: 'Integrated Ombudsman Scheme portal for unresolved bank complaints',
      url: 'https://cms.rbi.org.in',
      icon: Icons.gavel_rounded,
    ),
    OfficialSourceLink(
      title: 'National Cyber Crime Portal (Helpline 1930)',
      subtitle: 'Report ATM fraud & unauthorised financial transactions 24×7',
      url: 'https://cybercrime.gov.in',
      icon: Icons.report_outlined,
    ),
    OfficialSourceLink(
      title: 'RBI Charter of Customer Rights',
      subtitle: 'Official press release detailing the 5 core banking customer rights',
      url: 'https://www.rbi.org.in/scripts/BS_PressReleaseDisplay.aspx?prid=32646',
      icon: Icons.description_outlined,
    ),
    OfficialSourceLink(
      title: 'RBI Consumer Education & Protection',
      subtitle: 'Official RBI guides, circulars, and grievance FAQs',
      url: 'https://rbi.org.in/commonperson/English/Scripts/ConsumerEducation.aspx',
      icon: Icons.school_outlined,
    ),
    OfficialSourceLink(
      title: 'RBI Kehta Hai (Public Awareness)',
      subtitle: 'Official RBI safe banking tips and scam alerts',
      url: 'https://www.rbi.org.in/commonman/english/scripts/RBIKehtaHai.aspx',
      icon: Icons.campaign_outlined,
    ),
    OfficialSourceLink(
      title: 'RBI Sachet Portal',
      subtitle: 'Check regulated entities and report illegal deposit/financial schemes',
      url: 'https://sachet.rbi.org.in',
      icon: Icons.verified_outlined,
    ),
  ];
}
