import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_strings.dart';
import '../core/services/bookmark_service.dart';
import '../core/services/daily_challenge_service.dart';
import '../core/services/notes_service.dart';
import '../core/services/notification_service.dart';
import '../core/services/quiz_history_service.dart';
import '../core/services/safety_progress_service.dart';
import '../core/services/settings_service.dart';
import '../core/theme/app_colors.dart';
import '../widgets/responsive_body.dart';
import 'banking_rights_screen.dart';
import 'learning_progress_screen.dart';
import 'offline_access_screen.dart';
import 'personal_notes_screen.dart';

/// User profile & settings tab with editable display name, learning statistics,
/// quiz history, notification preference, privacy info, app details, and
/// confirmed progress reset. Never collects banking credentials.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    required this.onOpenChecklist,
    required this.onOpenEmergency,
    required this.onNavigateTab,
  });

  final VoidCallback onOpenChecklist;
  final VoidCallback onOpenEmergency;
  final ValueChanged<int> onNavigateTab;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final SettingsService _settings = SettingsService.instance;
  final SafetyProgressService _progress = SafetyProgressService.instance;
  final BookmarkService _bookmarks = BookmarkService.instance;
  final QuizHistoryService _quizHistory = QuizHistoryService.instance;
  final DailyChallengeService _daily = DailyChallengeService.instance;

  @override
  void initState() {
    super.initState();
    _settings.load();
    _progress.load();
    _bookmarks.load();
    _quizHistory.load();
    _daily.load();
  }

  Future<void> _editDisplayName() async {
    final newName = await showDialog<String>(
      context: context,
      builder: (_) => _EditNameDialog(initialName: _settings.displayName),
    );
    if (newName != null) {
      await _settings.setDisplayName(newName);
    }
  }

  Future<void> _toggleSafetyReminders(bool enabled) async {
    if (enabled) {
      final granted = await NotificationService.instance.requestPermission();
      if (!granted) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Notification permission was denied in Android settings.',
            ),
          ),
        );
        return;
      }
    }
    await _settings.setNotificationsEnabled(enabled);
    await NotificationService.instance.syncFromSettings(_settings);
  }

  Future<void> _toggleLearningReminders(bool enabled) async {
    if (enabled) {
      final granted = await NotificationService.instance.requestPermission();
      if (!granted) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Notification permission was denied in Android settings.',
            ),
          ),
        );
        return;
      }
    }
    await _settings.setLearningRemindersEnabled(enabled);
    await NotificationService.instance.syncFromSettings(_settings);
  }

  Future<void> _pickReminderTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _settings.reminderTime,
    );
    if (picked == null) return;
    await _settings.setReminderTime(picked);
    await NotificationService.instance.syncFromSettings(_settings);
  }

  String _formatTime(TimeOfDay time) {
    final h = time.hour.toString().padLeft(2, '0');
    final m = time.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  Future<void> _confirmResetProgress() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset all progress?'),
        content: const Text(
          'This clears your safety score, checklist marks, quiz history, daily challenge streak, bookmarks, and personal notes on this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.danger,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _progress.resetAll();
      await _quizHistory.clearHistory();
      await _daily.resetAll();
      await _bookmarks.clearAll();
      await NotesService.instance.clearAll();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Local progress reset successfully')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final s = AppStrings.of(context);

    return SafeArea(
      child: ListenableBuilder(
        listenable: Listenable.merge([
          _settings,
          _progress,
          _bookmarks,
          _quizHistory,
          _daily,
        ]),
        builder: (context, _) {
          return SingleChildScrollView(
            child: ResponsiveBody(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Editable profile header
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: colorScheme.primaryContainer,
                            child: Icon(
                              Icons.shield_rounded,
                              color: colorScheme.primary,
                              size: 30,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _settings.displayName,
                                  style: textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Status: ${_progress.scoreLabel}',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  'Offline-first • No banking credentials',
                                  style: textTheme.labelSmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Edit display name',
                            onPressed: _editDisplayName,
                            icon: const Icon(Icons.edit_outlined),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Summary stats
                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          label: 'Score',
                          value: '${_progress.safetyScore}%',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatCard(
                          label: 'Guides',
                          value:
                              '${_progress.guidesReadCount}/${_progress.totalGuides}',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatCard(
                          label: 'Saved',
                          value: '${_bookmarks.count}',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.sectionSpacing),

                  // Safety tools
                  Text(
                    s.safetyTools,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(
                            Icons.checklist_rounded,
                            color: colorScheme.primary,
                          ),
                          title: Text(s.preVisitChecklist),
                          subtitle: Text(
                            '${_progress.checklistCompletedCount} of ${_progress.totalChecklistItems} checks completed',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: widget.onOpenChecklist,
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        ListTile(
                          leading: Icon(
                            Icons.health_and_safety_outlined,
                            color: colorScheme.primary,
                          ),
                          title: Text(s.emergencyTitle),
                          subtitle: Text(
                            s.t(
                              'Calm steps for urgent ATM issues',
                              'அவசர ஏடிஎம் சிக்கல்களுக்கான அமைதியான படிகள்',
                            ),
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: widget.onOpenEmergency,
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        ListTile(
                          leading: Icon(
                            Icons.bookmark_outline_rounded,
                            color: colorScheme.primary,
                          ),
                          title: Text(s.navBookmarks),
                          subtitle: Text(
                            '${_bookmarks.count} ${s.t('offline guides bookmarked', 'ஆஃப்லைன் வழிகாட்டிகள் சேமிக்கப்பட்டது')}',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => widget.onNavigateTab(3),
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        ListTile(
                          leading: Icon(
                            Icons.offline_pin_outlined,
                            color: colorScheme.primary,
                          ),
                          title: Text(s.offlineAccess),
                          subtitle: Text(
                            s.t(
                              'See what works offline vs. needs internet',
                              'ஆஃப்லைன் மற்றும் இணைய வசதிகளைப் பார்',
                            ),
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const OfflineAccessScreen(),
                            ),
                          ),
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        ListTile(
                          leading: Icon(
                            Icons.note_alt_outlined,
                            color: colorScheme.primary,
                          ),
                          title: Text(s.personalNotes),
                          subtitle: Text(
                            s.t(
                              'Private offline reminders & dispute IDs',
                              'தனிப்பட்ட ஆஃப்லைன் நினைவூட்டல்கள் & புகார் எண்கள்',
                            ),
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const PersonalNotesScreen(),
                            ),
                          ),
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        ListTile(
                          leading: Icon(
                            Icons.bar_chart_rounded,
                            color: colorScheme.primary,
                          ),
                          title: Text(s.learningProgressTitle),
                          subtitle: Text(
                            s.t(
                              'Charts, quiz scores, checklist & streaks',
                              'வரைபடங்கள், வினாடி வினா மதிப்பெண்கள் & தொடர்ச்சி',
                            ),
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const LearningProgressScreen(),
                            ),
                          ),
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        ListTile(
                          leading: Icon(
                            Icons.account_balance_outlined,
                            color: colorScheme.primary,
                          ),
                          title: Text(s.bankingRights),
                          subtitle: Text(
                            s.t(
                              'RBI rules, Ombudsman & official portals',
                              'RBI விதிகள், குறைதீர்ப்பாளர் & அதிகாரப்பூர்வ தளங்கள்',
                            ),
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const BankingRightsScreen(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppConstants.sectionSpacing),

                  // Recent quiz history preview
                  Text(
                    s.quizHistory,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Card(
                    child: ListTile(
                      leading: Icon(
                        Icons.quiz_outlined,
                        color: colorScheme.primary,
                      ),
                      title: Text(
                        _quizHistory.totalAttempts == 0
                            ? s.t(
                                'No quiz attempts yet',
                                'வினாடி வினா முயற்சிகள் இன்னும் இல்லை',
                              )
                            : '${_quizHistory.totalAttempts} ${s.t('attempts', 'முயற்சிகள்')} • ${s.t('Best', 'சிறந்தது')} ${_quizHistory.bestPercentage}%',
                      ),
                      subtitle: Text(
                        s.t(
                          'Tap to practice in the Quiz tab',
                          'வினாடி வினா தாவலில் பயிற்சி செய்ய தட்டவும்',
                        ),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => widget.onNavigateTab(2),
                    ),
                  ),
                  const SizedBox(height: AppConstants.sectionSpacing),

                  // Preferences
                  Text(
                    s.settings,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.translate_rounded,
                                    color: colorScheme.primary,
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(
                                      s.language,
                                      style: textTheme.bodyLarge,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                width: double.infinity,
                                child: SegmentedButton<String>(
                                  segments: [
                                    ButtonSegment<String>(
                                      value: 'en',
                                      label: Text(s.englishLabel),
                                    ),
                                    ButtonSegment<String>(
                                      value: 'ta',
                                      label: Text(s.tamilLabel),
                                    ),
                                  ],
                                  selected: <String>{_settings.languageCode},
                                  onSelectionChanged: (selection) {
                                    _settings.setLanguageCode(selection.first);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.brightness_6_outlined,
                                    color: colorScheme.primary,
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(
                                      s.appearance,
                                      style: textTheme.bodyLarge,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                width: double.infinity,
                                child: SegmentedButton<ThemeMode>(
                                  segments: const [
                                    ButtonSegment<ThemeMode>(
                                      value: ThemeMode.system,
                                      label: Text('System'),
                                      icon: Icon(Icons.brightness_auto_outlined, size: 16),
                                    ),
                                    ButtonSegment<ThemeMode>(
                                      value: ThemeMode.light,
                                      label: Text('Light'),
                                      icon: Icon(Icons.light_mode_outlined, size: 16),
                                    ),
                                    ButtonSegment<ThemeMode>(
                                      value: ThemeMode.dark,
                                      label: Text('Dark'),
                                      icon: Icon(Icons.dark_mode_outlined, size: 16),
                                    ),
                                  ],
                                  selected: <ThemeMode>{_settings.themeMode},
                                  onSelectionChanged: (selection) {
                                    _settings.setThemeMode(selection.first);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        SwitchListTile(
                          secondary: Icon(
                            Icons.notifications_outlined,
                            color: colorScheme.primary,
                          ),
                          title: Text(s.dailySafetyReminders),
                          subtitle: Text(
                            s.t(
                              'Optional notification preference saved locally',
                              'விருப்ப அறிவிப்பு அமைப்பு சாதனத்தில் சேமிக்கப்படும்',
                            ),
                          ),
                          value: _settings.notificationsEnabled,
                          onChanged: _toggleSafetyReminders,
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        SwitchListTile(
                          secondary: Icon(
                            Icons.school_outlined,
                            color: colorScheme.primary,
                          ),
                          title: Text(
                            s.t(
                              'Learning notifications',
                              'கற்றல் நினைவூட்டல்கள்',
                            ),
                          ),
                          subtitle: Text(
                            s.t(
                              'Daily quiz & flashcard study nudge',
                              'தினசரி வினாடி வினா & ஃபிளாஷ்கார்டு நினைவூட்டல்',
                            ),
                          ),
                          value: _settings.learningRemindersEnabled,
                          onChanged: _toggleLearningReminders,
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        ListTile(
                          leading: Icon(
                            Icons.access_time_rounded,
                            color: colorScheme.primary,
                          ),
                          title: Text(
                            s.t('Reminder time', 'நினைவூட்டல் நேரம்'),
                          ),
                          subtitle: Text(_formatTime(_settings.reminderTime)),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: _pickReminderTime,
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        ListTile(
                          leading: const Icon(
                            Icons.restart_alt_rounded,
                            color: AppColors.danger,
                          ),
                          title: Text(
                            s.resetProgress,
                            style: const TextStyle(color: AppColors.danger),
                          ),
                          subtitle: Text(
                            s.t(
                              'Clear local learning, quiz, checklist & note data',
                              'கற்றல், வினாடி வினா, பட்டியல் & குறிப்புகளை அழி',
                            ),
                          ),
                          onTap: _confirmResetProgress,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppConstants.sectionSpacing),

                  // Privacy & About
                  Text(
                    s.privacyAndAbout,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Card(
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(
                            Icons.privacy_tip_outlined,
                            color: colorScheme.primary,
                          ),
                          title: Text(s.privacyFirst),
                          subtitle: Text(
                            s.t(
                              'Cashora never collects PINs, OTPs, CVVs, card numbers, or bank passwords. All preferences stay on your device.',
                              'கஷோரா PIN, OTP, CVV, அட்டை எண் அல்லது வங்கி கடவுச்சொற்களைச் சேகரிக்காது.',
                            ),
                          ),
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        const ListTile(
                          leading: Icon(Icons.info_outline_rounded),
                          title: Text(AppConstants.appTitle),
                          subtitle:
                              Text('Version ${AppConstants.version} • Offline'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Column(
          children: [
            Text(
              value,
              style: textTheme.titleMedium?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EditNameDialog extends StatefulWidget {
  const _EditNameDialog({required this.initialName});

  final String initialName;

  @override
  State<_EditNameDialog> createState() => _EditNameDialogState();
}

class _EditNameDialogState extends State<_EditNameDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit display name'),
      content: TextField(
        controller: _controller,
        maxLength: 32,
        decoration: const InputDecoration(
          labelText: 'Display name',
          hintText: 'Your preferred name',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text.trim()),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
