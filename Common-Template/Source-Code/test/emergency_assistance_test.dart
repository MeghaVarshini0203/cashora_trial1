import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/screens/emergency_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Emergency Assistance displays playbooks and verified links', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const Scaffold(body: EmergencyScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('If you feel unsafe, leave first'), findsOneWidget);
    expect(find.text('Verified official reporting links'), findsOneWidget);
    expect(find.text('National Cyber Crime Helpline (1930)'), findsOneWidget);
    expect(find.text('National Cyber Crime Reporting Portal'), findsOneWidget);
    expect(find.text('RBI Complaint Management System (CMS)'), findsOneWidget);
    expect(find.text('State Bank of India (SBI) Fraud Helpline'), findsOneWidget);
    expect(find.text('HDFC Bank — Report Unauthorised Transactions'), findsOneWidget);
    expect(find.text('ICICI Bank — Report a Fraud'), findsOneWidget);
    expect(find.text('Axis Bank — Fraud & Dispute Support'), findsOneWidget);
  });
}
