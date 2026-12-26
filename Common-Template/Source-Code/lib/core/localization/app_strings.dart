import 'package:material_ui/material_ui.dart';

import '../services/settings_service.dart';

/// Complete English & Tamil localization helper for Cashora.
class AppStrings {
  AppStrings._(this.isTamil);

  final bool isTamil;

  static AppStrings of(BuildContext context) {
    return AppStrings._(SettingsService.instance.isTamil);
  }

  static AppStrings get current =>
      AppStrings._(SettingsService.instance.isTamil);

  String t(String en, String ta) => isTamil ? ta : en;

  // Navigation & App Bar
  String get appName => t('Cashora', 'கஷோரா');
  String get navHome => t('Home', 'முகப்பு');
  String get navLearn => t('Learn', 'கற்க');
  String get navQuiz => t('Quiz', 'வினாடி வினா');
  String get navBookmarks => t('Bookmarks', 'சேமிப்பு');
  String get navProfile => t('Profile', 'சுயவிவரம்');

  String get titleLearn => t('Learn', 'கற்றல்');
  String get titleQuiz => t('Safety Quiz', 'பாதுகாப்பு வினாடி வினா');
  String get titleBookmarks => t('Bookmarks', 'சேமித்தவை');
  String get titleProfile => t('Profile', 'சுயவிவரம்');
  String get searchTooltip => t('Search', 'தேடு');

  // Onboarding
  String get skip => t('Skip', 'தவிர்');
  String get next => t('Next', 'அடுத்து');
  String get getStarted => t('Get Started', 'தொடங்கவும்');

  // Home Dashboard
  String get welcomeToCashora =>
      t('Welcome to Cashora', 'கஷோராவிற்கு வரவேற்கிறோம்');
  String get welcomeSubtitle => t(
        'Your calm, offline ATM safety companion.',
        'உங்கள் அமைதியான, ஆஃப்லைன் ஏடிஎம் பாதுகாப்பு துணை.',
      );
  String get safetyScoreTitle =>
      t('ATM Safety Score', 'ஏடிஎம் பாதுகாப்பு மதிப்பெண்');
  String get startChecklist =>
      t('Start pre-visit checklist', 'முன்-சரிபார்ப்பு பட்டியலைத் தொடங்கு');
  String get reviewChecklist =>
      t('Review pre-visit checklist', 'சரிபார்ப்பு பட்டியலைப் பார்');
  String get dailyTipBadge => t('DAILY TIP', 'இன்றைய குறிப்பு');
  String get readTip => t('Read tip', 'குறிப்பைப் படி');
  String get reviewTip => t('Review tip', 'மீண்டும் படி');
  String get learningProgress => t('Learning progress', 'கற்றல் முன்னேற்றம்');
  String get continueLearning => t('Continue learning', 'தொடர்ந்து கற்க');
  String get reviewGuides => t('Review guides', 'வழிகாட்டிகளைப் பார்');
  String get quickActions => t('Quick actions', 'விரைவு செயல்கள்');
  String get exploreFeatures =>
      t('Explore safety features', 'பாதுகாப்பு அம்சங்கள்');
  String get essentialHabits => t('Essential habits', 'முக்கிய பழக்கங்கள்');
  String get seeAll => t('See all', 'அனைத்தும்');
  String get offlineBanner => t(
        'Available offline anytime — no account or internet required.',
        'எப்போதும் ஆஃப்லைனில் கிடைக்கும் — கணக்கு அல்லது இணையம் தேவையில்லை.',
      );

  // Quick actions & feature titles
  String get safetyGuides => t('Safety guides', 'பாதுகாப்பு வழிகாட்டிகள்');
  String get checklist => t('Checklist', 'சரிபார்ப்பு பட்டியல்');
  String get preVisitChecklist =>
      t('Pre-Visit Checklist', 'முன்-சரிபார்ப்பு பட்டியல்');
  String get emergencyHelp => t('Emergency help', 'அவசர உதவி');
  String get emergencyTitle => t('Emergency Help', 'அவசர உதவி');
  String get spotSkimmers => t('Spot skimmers', 'ஸ்கிம்மர் கண்டறிதல்');
  String get atmSafetyGuide =>
      t('ATM Safety Guide', 'ஏடிஎம் பாதுகாப்பு வழிகாட்டி');
  String get fraudAwareness => t('Fraud Awareness', 'மோசடி விழிப்புணர்வு');
  String get problemSolver =>
      t('Transaction Problem Solver', 'பரிவர்த்தனை சிக்கல் தீர்வு');
  String get bankingRights =>
      t('Banking Rights (India)', 'வங்கி உரிமைகள் (இந்தியா)');
  String get dailyChallenge => t('Daily Challenge', 'தினசரி சவால்');
  String get flashcards => t('Flashcards', 'ஃபிளாஷ்கார்டுகள்');
  String get realLifeScenarios =>
      t('Real-Life Scenarios', 'நடைமுறை சூழ்நிலைகள்');
  String get learningProgressTitle =>
      t('Learning Progress', 'கற்றல் முன்னேற்றம்');
  String get offlineAccess => t('Offline Access', 'ஆஃப்லைன் அணுகல்');
  String get personalNotes => t('Personal Notes', 'தனிப்பட்ட குறிப்புகள்');
  String get globalSearch => t('Search Cashora', 'கஷோராவில் தேடு');

  // Common Buttons & Messages
  String get cancel => t('Cancel', 'ரத்து செய்');
  String get save => t('Save', 'சேமி');
  String get reset => t('Reset', 'மீட்டமை');
  String get delete => t('Delete', 'நீக்கு');
  String get clear => t('Clear', 'அழி');
  String get previous => t('Previous', 'முந்தையது');
  String get startQuiz => t('Start Quiz', 'வினாடி வினாவைத் தொடங்கு');
  String get retryQuiz => t('Retry quiz', 'மீண்டும் முயற்சி செய்');
  String get nextQuestion => t('Next question', 'அடுத்த கேள்வி');
  String get viewResults => t('View results', 'முடிவுகளைப் பார்');
  String get noSavedTips => t('No saved tips yet', 'சேமித்த குறிப்புகள் இல்லை');
  String get browseLearnGuides =>
      t('Browse Learn guides', 'கற்றல் வழிகாட்டிகளைப் பார்');

  // Profile & Settings
  String get safetyTools => t('Safety tools', 'பாதுகாப்பு கருவிகள்');
  String get quizHistory => t('Quiz history', 'வினாடி வினா வரலாறு');
  String get settings => t('Settings', 'அமைப்புகள்');
  String get appearance => t('Appearance', 'தோற்றம்');
  String get language => t('Language', 'மொழி');
  String get englishLabel => t('English', 'English');
  String get tamilLabel => t('தமிழ் (Tamil)', 'தமிழ்');
  String get dailySafetyReminders =>
      t('Daily safety reminders', 'தினசரி பாதுகாப்பு நினைவூட்டல்');
  String get resetProgress => t('Reset progress', 'முன்னேற்றத்தை மீட்டமை');
  String get privacyAndAbout =>
      t('Privacy & About', 'தனியுரிமை & விவரம்');
  String get privacyFirst => t('Privacy first', 'தனியுரிமை முதன்மை');
}
