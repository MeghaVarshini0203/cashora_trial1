import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../data/banking_rights_data.dart';
import '../models/banking_right.dart';
import '../widgets/connectivity_badge.dart';
import '../widgets/responsive_body.dart';
import '../widgets/section_header.dart';

/// Displays verified Indian banking rights, customer responsibilities,
/// RBI ATM/fraud rules, escalation steps, and clickable official sources.
class BankingRightsScreen extends StatelessWidget {
  const BankingRightsScreen({super.key});

  Future<void> _openUrl(BuildContext context, String urlString) async {
    final uri = Uri.parse(urlString);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open $urlString')),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open $urlString')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Banking Rights (India)'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveBody(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Intro & general vs bank-specific policy callout
                Card(
                  color: colorScheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.account_balance_rounded,
                              color: colorScheme.primary,
                              size: 22,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Know Your Rights & Protections',
                                style: textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          BankingRightsData.scopeDisclaimer,
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onPrimaryContainer,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            _ScopeBadge(scope: PolicyScope.rbiRule),
                            _ScopeBadge(scope: PolicyScope.bankSpecific),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.sectionSpacing),

                // 1. Customer rights
                const SectionHeader(title: 'Customer rights'),
                const SizedBox(height: 8),
                ...BankingRightsData.customerRights.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _RightCard(item: item),
                  ),
                ),
                const SizedBox(height: AppConstants.sectionSpacing - 8),

                // 2. Customer responsibilities
                const SectionHeader(title: 'Customer responsibilities'),
                const SizedBox(height: 8),
                ...BankingRightsData.responsibilities.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _RightCard(item: item),
                  ),
                ),
                const SizedBox(height: AppConstants.sectionSpacing - 8),

                // 3. Failed ATM transactions & unauthorised fraud liability
                const SectionHeader(title: 'ATM complaints & fraud rules'),
                const SizedBox(height: 8),
                ...BankingRightsData.atmAndFraudRules.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _RightCard(item: item),
                  ),
                ),
                const SizedBox(height: AppConstants.sectionSpacing - 8),

                // 4. Escalation path
                const SectionHeader(title: 'How to escalate complaints'),
                const SizedBox(height: 8),
                Card(
                  color: AppColors.successContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: BankingRightsData.escalationSteps
                          .asMap()
                          .entries
                          .map(
                            (entry) => Padding(
                              padding: EdgeInsets.only(
                                bottom: entry.key ==
                                        BankingRightsData
                                                .escalationSteps.length -
                                            1
                                    ? 0
                                    : 10,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.check_circle_outline_rounded,
                                    color: AppColors.success,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      entry.value,
                                      style: textTheme.bodySmall?.copyWith(
                                        color: colorScheme.onSurface,
                                        height: 1.4,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.sectionSpacing),

                // 5. Verified Official Sources (clickable external links)
                const SectionHeader(title: 'Verified official sources'),
                const SizedBox(height: 4),
                const ConnectivityBadge(requiresInternet: true),
                const SizedBox(height: 6),
                Text(
                  'Tap any official RBI or Government of India portal to open it externally.',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 10),
                ...BankingRightsData.officialSources.map(
                  (source) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => _openUrl(context, source.url),
                        borderRadius:
                            BorderRadius.circular(AppConstants.cardRadius),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(9),
                                decoration: BoxDecoration(
                                  color: colorScheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: Icon(
                                  source.icon,
                                  color: colorScheme.primary,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      source.title,
                                      style: textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      source.subtitle,
                                      style: textTheme.bodySmall?.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      source.url,
                                      style: textTheme.labelSmall?.copyWith(
                                        color: colorScheme.primary,
                                        decoration: TextDecoration.underline,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 6),
                              Icon(
                                Icons.open_in_new_rounded,
                                size: 18,
                                color: colorScheme.primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RightCard extends StatelessWidget {
  const _RightCard({required this.item});

  final BankingRightItem item;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(item.icon, color: colorScheme.primary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ScopeBadge(scope: item.scope),
                  const SizedBox(height: 6),
                  Text(
                    item.title,
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.description,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                  if (item.reference != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      'Ref: ${item.reference}',
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScopeBadge extends StatelessWidget {
  const _ScopeBadge({required this.scope});

  final PolicyScope scope;

  @override
  Widget build(BuildContext context) {
    final isRbi = scope == PolicyScope.rbiRule;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: isRbi ? AppColors.primaryContainer : AppColors.warningContainer,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: (isRbi ? AppColors.primary : AppColors.warning)
              .withValues(alpha: 0.25),
        ),
      ),
      child: Text(
        scope.label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: isRbi ? AppColors.primary : AppColors.warning,
        ),
      ),
    );
  }
}
