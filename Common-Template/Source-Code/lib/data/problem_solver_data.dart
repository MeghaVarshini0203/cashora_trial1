import 'package:material_ui/material_ui.dart';

import '../models/problem_scenario.dart';

/// Offline curated guidance for resolving common ATM transaction problems safely.
class ProblemSolverData {
  ProblemSolverData._();

  static const String privacyNotice =
      'Cashora never collects, asks for, or stores your PIN, OTP, CVV, or full card number. Share details only through your bank\'s official app, branch, or verified helpline.';

  static const List<String> generalComplaintTips = [
    'Use only your bank\'s official mobile app, website, branch desk, or the helpline printed on the back of your card.',
    'Ask for a written complaint / dispute reference number and keep it until funds settle.',
    'Never dial random helpline stickers pasted onto the ATM kiosk frame.',
    'If a bank does not resolve your dispute within its stated timeframe, escalate via its grievance officer or official banking ombudsman.',
  ];

  static const List<String> generalRecordsChecklist = [
    'Date and approximate time of the transaction',
    'ATM location / bank name / ATM ID printed on the booth or receipt',
    'Requested amount vs. amount received (if any)',
    'SMS/app alert screenshot (with any sensitive digits hidden)',
    'Printed receipt or on-screen error message photo',
    'Official bank complaint reference number and follow-up date',
  ];

  static const List<ProblemScenario> scenarios = [
    ProblemScenario(
      id: 'cash-not-received',
      title: 'Cash Not Received',
      summary:
          'Your account was debited, but the ATM dispensed no cash or showed an error.',
      urgency: ProblemUrgency.high,
      icon: Icons.money_off_csred_outlined,
      expectedTimeline: 'Typically auto-reversed within 3–5 business days',
      immediateSteps: [
        'Stay calm and wait 30–60 seconds to see if the machine cancels automatically.',
        'Check the cash dispenser shutter to verify no money is stuck or blocked by a strip.',
        'Wait for the screen to return to the welcome display and take your card back.',
        'Note the ATM ID, bank name, exact time, and debited amount from your alert.',
      ],
      avoidList: [
        'Do not leave your session open or hand your card to a bystander.',
        'Do not share your PIN or OTP with anyone claiming they can "push the cash out."',
        'Do not immediately retry large withdrawals on the same faulty machine.',
      ],
      complaintSteps: [
        'Open your bank\'s official mobile app and check whether the entry shows "Pending" or "Completed".',
        'Raise a "Failed ATM Withdrawal / Cash Not Dispensed" dispute if the debit is not auto-reversed.',
        'Save the complaint ticket or reference ID provided by your bank.',
        'Follow up with the bank branch if the reversal does not arrive after the stated timeline.',
      ],
      recordsToKeep: [
        'ATM receipt (even if it prints a failure or zero balance)',
        'Date, exact time, and ATM location / booth ID',
        'SMS or push notification showing the debited amount',
        'Bank dispute ticket / complaint reference number',
      ],
    ),
    ProblemScenario(
      id: 'incorrect-amount',
      title: 'Incorrect Amount Dispensed',
      summary:
          'The machine gave less cash than requested or debited a different amount.',
      urgency: ProblemUrgency.high,
      icon: Icons.calculate_outlined,
      expectedTimeline: 'Usually reconciled after ATM cash audit (5–7 business days)',
      immediateSteps: [
        'Confirm you have retrieved every bill from the dispenser and check the shutter.',
        'Move to a safe, private spot before carefully counting the bills received.',
        'Compare the actual cash counted against your SMS/app debit alert and receipt.',
        'Record the exact shortfall (requested amount minus received amount) right away.',
      ],
      avoidList: [
        'Do not fan out or count bills openly right in front of the ATM.',
        'Do not discard the printed receipt until the difference is fully refunded.',
        'Do not post screenshots showing your account number or card digits online.',
      ],
      complaintSteps: [
        'Report the shortfall to your bank the same day through its official app or customer care.',
        'State the requested amount, the amount actually dispensed, and the ATM ID.',
        'Request reconciliation against the ATM\'s physical cash balance log.',
        'Save the reference number and track the follow-up date on your statement.',
      ],
      recordsToKeep: [
        'Printed ATM receipt showing requested amount',
        'Exact count of bills received and total shortfall amount',
        'ATM location, booth ID, date, and transaction time',
        'SMS/app debit confirmation and bank complaint ID',
      ],
    ),
    ProblemScenario(
      id: 'failed-transaction',
      title: 'Failed Transaction',
      summary:
          'The transaction timed out, cancelled mid-way, or left a temporary pending hold.',
      urgency: ProblemUrgency.standard,
      icon: Icons.sync_problem_outlined,
      expectedTimeline: 'Pending holds usually clear within 24–72 hours',
      immediateSteps: [
        'Press Cancel firmly once and wait until the ATM returns to its welcome screen.',
        'Confirm your card is safely back in your hand before stepping away.',
        'Check your banking app to verify whether the balance shows a pending hold or reversal.',
        'If you still need cash, switch to a different, well-lit bank branch ATM.',
      ],
      avoidList: [
        'Do not repeatedly enter your PIN on a frozen or flickering screen.',
        'Do not assume a "failed" screen means no hold was placed — always check alerts.',
        'Do not call phone numbers written in marker or taped onto the ATM.',
      ],
      complaintSteps: [
        'Wait 24 hours if the entry is marked "Pending" — most holds drop off automatically.',
        'If the amount remains deducted after the timeout window, submit a transaction dispute in your bank app.',
        'Provide the date, time, ATM operator, and last error message seen.',
        'Keep the complaint ID until the final statement confirms full reversal.',
      ],
      recordsToKeep: [
        'Date, time, and ATM location / ID',
        'On-screen error message or failure code (if shown)',
        'Screenshot of the pending or posted debit alert',
        'Bank dispute reference number (if escalated)',
      ],
    ),
    ProblemScenario(
      id: 'retained-card',
      title: 'Retained or Stuck Card',
      summary:
          'The ATM did not return your card after the session ended or during an error.',
      urgency: ProblemUrgency.immediate,
      icon: Icons.credit_card_outlined,
      expectedTimeline: 'Freeze card immediately; replacement issued by your bank',
      immediateSteps: [
        'Stay at the machine for 60 seconds and press the Cancel button firmly.',
        'Check that no thin sleeve or tape is visibly blocking the card slot mouth.',
        'Open your official banking app right away and temporarily freeze or block the card.',
        'If inside a staffed bank branch during open hours, inform branch staff immediately.',
      ],
      avoidList: [
        'Never re-enter your PIN because a stranger suggests a "secret unlock code."',
        'Never leave the machine unlocked or walk away before freezing the card.',
        'Never give your card PIN or full card number to anyone standing nearby.',
      ],
      complaintSteps: [
        'Call your bank\'s official 24/7 card-loss helpline (from the official app or website) to permanently block it if stuck at an off-site ATM.',
        'Log the exact ATM booth location and time the card was retained.',
        'Request a replacement card through your bank\'s official app or branch.',
        'Review recent alerts to confirm zero unauthorized withdrawals happened afterward.',
      ],
      recordsToKeep: [
        'Date, time, and exact ATM booth address / ID',
        'Time you froze or blocked the card in the bank app',
        'Card-block / replacement confirmation reference number',
        'Last authorized transaction amount before retention',
      ],
    ),
    ProblemScenario(
      id: 'unauthorized-transaction',
      title: 'Unauthorized Transaction',
      summary:
          'You received a debit alert for a withdrawal you did not make or authorize.',
      urgency: ProblemUrgency.immediate,
      icon: Icons.gpp_bad_outlined,
      expectedTimeline: 'Act immediately — fast reporting strengthens fraud protection',
      immediateSteps: [
        'Immediately freeze or permanently block the affected card in your official banking app.',
        'Call your bank\'s official fraud helpline right away to report the unauthorized debit.',
        'Change your ATM PIN and online banking password from a trusted device.',
        'Check your recent statement for any other unfamiliar small or large charges.',
      ],
      avoidList: [
        'Never share your PIN, OTP, CVV, or full card digits over unsolicited calls or texts.',
        'Never install remote-access apps offered by anyone claiming to investigate fraud.',
        'Do not wait days hoping the charge reverses — unauthorized debits require immediate action.',
      ],
      complaintSteps: [
        'File a formal unauthorized transaction / fraud dispute immediately via your bank\'s official channel.',
        'Request written confirmation and the official complaint reference number.',
        'If required by local rules, file a cybercrime or police report using the bank statement reference.',
        'Monitor claim updates and follow up in writing if deadlines pass.',
      ],
      recordsToKeep: [
        'Exact date, time, amount, and merchant/ATM name from alerts',
        'Time you froze/blocked the card and contacted the bank',
        'Bank fraud dispute reference number and agent/branch name',
        'Copies of SMS/email alerts and police/cybercrime report number (if filed)',
      ],
    ),
  ];
}
