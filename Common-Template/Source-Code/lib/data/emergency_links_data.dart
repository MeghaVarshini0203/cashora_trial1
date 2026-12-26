import 'package:material_ui/material_ui.dart';

/// Verified official Indian bank and cybercrime reporting link.
class VerifiedEmergencyLink {
  const VerifiedEmergencyLink({
    required this.name,
    required this.detail,
    required this.url,
    required this.icon,
    this.isPhone = false,
  });

  final String name;
  final String detail;
  final String url;
  final IconData icon;
  final bool isPhone;
}

/// Verified official Indian reporting links (no invented helpline numbers).
class EmergencyLinksData {
  EmergencyLinksData._();

  static const String verificationNote =
      'Only verified Government of India, RBI, and official bank portals are listed below. For any other bank, use the number printed on the back of your debit card or inside your official banking app.';

  static const List<VerifiedEmergencyLink> links = [
    VerifiedEmergencyLink(
      name: 'National Cyber Crime Helpline (1930)',
      detail: '24×7 helpline to report financial cyber fraud in India',
      url: 'tel:1930',
      icon: Icons.call_rounded,
      isPhone: true,
    ),
    VerifiedEmergencyLink(
      name: 'National Cyber Crime Reporting Portal',
      detail: 'File official ATM & online financial fraud complaints',
      url: 'https://cybercrime.gov.in',
      icon: Icons.report_outlined,
    ),
    VerifiedEmergencyLink(
      name: 'RBI Complaint Management System (CMS)',
      detail: 'Free Integrated Ombudsman escalation after 30 days',
      url: 'https://cms.rbi.org.in',
      icon: Icons.gavel_outlined,
    ),
    VerifiedEmergencyLink(
      name: 'State Bank of India (SBI) Fraud Helpline',
      detail: 'Verified toll-free: 1800 11 1109 (or 1800 1234)',
      url: 'tel:1800111109',
      icon: Icons.account_balance_outlined,
      isPhone: true,
    ),
    VerifiedEmergencyLink(
      name: 'HDFC Bank — Report Unauthorised Transactions',
      detail: 'Official HDFC fraud & disputed transaction guidance',
      url: 'https://www.hdfcbank.com/personal/need-help/card-and-netbanking-related/reporting-of-unauthorised-transactions',
      icon: Icons.account_balance_outlined,
    ),
    VerifiedEmergencyLink(
      name: 'ICICI Bank — Report a Fraud',
      detail: 'Official ICICI safe banking & fraud reporting page',
      url: 'https://www.icicibank.com/personal-banking/insta-banking/safe-banking/report-a-fraud',
      icon: Icons.account_balance_outlined,
    ),
    VerifiedEmergencyLink(
      name: 'Axis Bank — Fraud & Dispute Support',
      detail: 'Official Axis Bank fraud request form',
      url: 'https://application.axis.bank.in/Webforms/axis-support/index.aspx?know=fraud',
      icon: Icons.account_balance_outlined,
    ),
  ];
}
