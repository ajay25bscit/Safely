// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appName => 'SAFELY';

  @override
  String get appTagline => 'உங்கள் உரிமைகளை அறியுங்கள். பாதுகாப்பாக இருங்கள்.';

  @override
  String get loading => 'ஏற்றுகிறது...';

  @override
  String get errorTitle => 'ஏதோ தவறு நடந்தது';

  @override
  String get errorBody =>
      'உங்கள் ஆஃப்லைன் நூலகத்தை ஏற்ற முடியவில்லை. மீண்டும் முயலவும்.';

  @override
  String get retry => 'மீண்டும் முயலவும்';

  @override
  String get cancel => 'ரத்து செய்';

  @override
  String get close => 'மூடு';

  @override
  String get ok => 'சரி';

  @override
  String get call => 'அழை';

  @override
  String get viewAll => 'அனைத்தையும் பார்';

  @override
  String get back => 'பின்செல்';

  @override
  String get onboardTitle1 => 'உங்கள் உரிமைகளை தினமும் அறியுங்கள்';

  @override
  String get onboardBody1 =>
      'இந்தியாவில் தனிநபர், குடும்பம், பணியிடம், இணையம், நுகர்வோர் மற்றும் சாலை பாதுகாப்பு உரிமைகள் குறித்த தெளிவான, நடைமுறை வழிகாட்டலை அறிந்துகொள்ளுங்கள்.';

  @override
  String get onboardTitle2 => 'ஆங்கிலம் அல்லது தமிழில் கற்றுக்கொள்ளுங்கள்';

  @override
  String get onboardBody2 =>
      'எப்போது வேண்டுமானாலும் மொழியை மாற்றலாம். ஒவ்வொரு தலைப்பு, வினாடி வினா மற்றும் பாதுகாப்பு குறிப்பும் இரு மொழிகளிலும், முழுவதும் இணையமின்றி கிடைக்கும்.';

  @override
  String get onboardTitle3 => 'அவசரத்தில் பாதுகாப்பாக செயல்படுங்கள்';

  @override
  String get onboardBody3 =>
      '112 மற்றும் பிற அதிகாரப்பூர்வ உதவி எண்களை ஒரே தட்டில் அழைக்கலாம்; நெருக்கடிக்கு முன் தயாராக வினாடி வினாக்களும் உதவும்.';

  @override
  String get skip => 'தவிர்';

  @override
  String get next => 'அடுத்து';

  @override
  String get getStarted => 'தொடங்குங்கள்';

  @override
  String onboardStep(int current, int total) {
    return 'படி $current / $total';
  }

  @override
  String get navHome => 'முகப்பு';

  @override
  String get navLearn => 'கற்க';

  @override
  String get navQuiz => 'வினா';

  @override
  String get navSaved => 'சேமிப்பு';

  @override
  String get navEmergency => 'அவசரம்';

  @override
  String get homeGreeting => 'வணக்கம், விழிப்புடன் இருங்கள்';

  @override
  String get homeWelcomeTitle =>
      'இன்று நீங்கள் பாதுகாப்பாக இருக்க நாங்கள் எப்படி உதவலாம்?';

  @override
  String get homeSearchHint =>
      'உரிமைகள், தலைப்புகள் அல்லது வார்த்தைகளைத் தேடுங்கள்';

  @override
  String get homeCategories => 'பாதுகாப்பு பிரிவுகள்';

  @override
  String get homeDailyTip => 'இன்றைய பாதுகாப்பு குறிப்பு';

  @override
  String get homeFeatured => 'சிறப்புத் தலைப்பு';

  @override
  String get homeContinue => 'கற்றலைத் தொடரவும்';

  @override
  String get homeStartHere => 'இங்கே தொடங்குங்கள்';

  @override
  String get homeQuizTitle => 'உங்கள் விழிப்புணர்வை சோதியுங்கள்';

  @override
  String get homeQuizSubtitle => 'தெளிவான விளக்கங்களுடன் சிறிய வினாடி வினா';

  @override
  String get homeEmergencyTitle => 'அவசர உதவி';

  @override
  String get homeEmergencySubtitle =>
      '112 அல்லது உதவி எண்ணை விரைவாக அழையுங்கள்';

  @override
  String get homeProgressTitle => 'உங்கள் கற்றல் முன்னேற்றம்';

  @override
  String homeProgressSubtitle(int completed, int total) {
    return '$total தலைப்புகளில் $completed முடிந்துள்ளன';
  }

  @override
  String get homeQuickActions => 'விரைவு செயல்கள்';

  @override
  String get homeFeaturedBadge => 'சிறப்பு';

  @override
  String get homeTipOfDay => 'இன்றைய குறிப்பு';

  @override
  String minRead(int minutes) {
    return '$minutes நிமிட வாசிப்பு';
  }

  @override
  String get startQuiz => 'வினாடி வினாவைத் தொடங்கு';

  @override
  String get viewProgress => 'முன்னேற்றத்தைப் பார்';

  @override
  String get callNow => 'இப்போது அழை';

  @override
  String get learnTitle => 'பாதுகாப்பு பிரிவுகள்';

  @override
  String get learnSubtitle =>
      'உங்கள் உரிமைகளையும் நடைமுறை படிகளையும் அறிய ஒரு பிரிவைத் தேர்ந்தெடுங்கள்.';

  @override
  String topicsCount(int count) {
    return '$count தலைப்புகள்';
  }

  @override
  String get searchTitle => 'தேடல்';

  @override
  String get searchHint =>
      'தலைப்புகள், பிரிவுகள் அல்லது வார்த்தைகளைத் தேடுங்கள்';

  @override
  String get searchPrompt =>
      '\'FIR\', \'POSH\', \'UPI\', \'ஹெல்மெட்\' அல்லது \'112\' போன்ற ஒரு சொல்லை உள்ளிடுங்கள்.';

  @override
  String get searchNoResults => 'தலைப்புகள் எதுவும் கிடைக்கவில்லை';

  @override
  String get searchNoResultsBody =>
      'வேறு சொல்லை முயற்சிக்கவும் அல்லது பாதுகாப்பு பிரிவுகளை உலாவவும்.';

  @override
  String searchResults(int count) {
    return '$count முடிவுகள்';
  }

  @override
  String get searchClear => 'தேடலை அழி';

  @override
  String get searchBrowse => 'பிரிவுகளை உலாவு';

  @override
  String get searchAllTopics => 'அனைத்து தலைப்புகள்';

  @override
  String get topicOverview => 'மேலோட்டம்';

  @override
  String get topicMeaning => 'இதன் பொருள்';

  @override
  String get topicRights => 'முக்கிய உரிமைகள்';

  @override
  String get topicExample => 'நிஜ வாழ்க்கை உதாரணம்';

  @override
  String get topicActions => 'பரிந்துரைக்கப்படும் செயல்கள்';

  @override
  String get topicNextSteps => 'சட்டப்படியான அடுத்த படிகள்';

  @override
  String get topicPrecautions => 'பாதுகாப்பு முன்னெச்சரிக்கைகள்';

  @override
  String get topicSources => 'அதிகாரப்பூர்வ ஆதாரங்கள்';

  @override
  String topicLastReviewed(String date) {
    return 'கடைசியாக சரிபார்க்கப்பட்டது: $date';
  }

  @override
  String get topicBookmark => 'சேமி';

  @override
  String get topicBookmarked => 'சேமிக்கப்பட்டது';

  @override
  String get topicMarkComplete => 'முடிந்ததாகக் குறி';

  @override
  String get topicCompleted => 'முடிந்தது';

  @override
  String get topicMarkIncomplete => 'முடியவில்லை எனக் குறி';

  @override
  String get topicQuizCta => 'உங்கள் அறிவைச் சோதியுங்கள்';

  @override
  String get topicQuizCtaBody =>
      'இந்தப் பிரிவில் 6 விரைவு வினாக்களுக்கு பதிலளியுங்கள்.';

  @override
  String get topicNotCompleted => 'இன்னும் முடிக்கவில்லை';

  @override
  String get topicCompletedBanner => 'இந்தத் தலைப்பை முடித்துள்ளீர்கள்';

  @override
  String get topicDisclaimer =>
      'பொதுவான விழிப்புணர்வு மட்டுமே. சட்டங்களும் நடைமுறைகளும் மாறலாம். உங்கள் குறிப்பிட்ட சூழலுக்கு தகுதியான வழக்கறிஞரை ஆலோசிக்கவும் அல்லது DLSA (15100)-ஐ அணுகவும்.';

  @override
  String get topicNotFound => 'தலைப்பு கிடைக்கவில்லை';

  @override
  String topicReadTime(int minutes) {
    return '$minutes நிமிட வாசிப்பு';
  }

  @override
  String get quizTitle => 'பாதுகாப்பு வினாடி வினா';

  @override
  String get quizSubtitle =>
      'உங்கள் புரிதலைச் சோதித்து ஒவ்வொரு பதிலிலிருந்தும் கற்றுக்கொள்ளுங்கள்.';

  @override
  String get quizChooseCategory => 'ஒரு வினாடி வினாவைத் தேர்ந்தெடுங்கள்';

  @override
  String get quizAllCategories => 'அனைத்து பிரிவுகளும்';

  @override
  String get quizAllCategoriesDesc =>
      'எல்லா பிரிவுகளிலிருந்தும் கலந்த 60 வினாக்கள்';

  @override
  String quizCategoryDesc(int count) {
    return '$count வினாக்கள்';
  }

  @override
  String get quizStart => 'வினாடி வினாவைத் தொடங்கு';

  @override
  String quizQuestion(int current, int total) {
    return 'வினா $current / $total';
  }

  @override
  String get quizCorrect => 'சரி!';

  @override
  String get quizIncorrect => 'சரியில்லை';

  @override
  String quizCorrectAnswer(String answer) {
    return 'சரியான பதில்: $answer';
  }

  @override
  String get quizExplanation => 'இது ஏன் முக்கியம்';

  @override
  String get quizNext => 'அடுத்த வினா';

  @override
  String get quizFinish => 'என் முடிவைப் பார்';

  @override
  String get quizResultTitle => 'வினாடி வினா முடிந்தது';

  @override
  String quizScore(int correct, int total) {
    return '$total-இல் $correct சரி';
  }

  @override
  String quizPercentage(int percent) {
    return '$percent%';
  }

  @override
  String get quizGreat => 'சிறப்பு! உங்கள் உரிமைகளை நன்கு அறிவீர்கள்.';

  @override
  String get quizGood =>
      'நல்ல முயற்சி. விளக்கங்களைப் படித்து அறிவை மேலும் வலுப்படுத்துங்கள்.';

  @override
  String get quizKeepLearning =>
      'கற்றலைத் தொடருங்கள். தலைப்பு வழிகாட்டிகளைப் படித்து மீண்டும் முயலுங்கள்.';

  @override
  String get quizRetake => 'மீண்டும் வினாடி வினா';

  @override
  String get quizBackToQuiz => 'வினாடி வினாவுக்குத் திரும்பு';

  @override
  String get quizHistory => 'சமீபத்திய முயற்சிகள்';

  @override
  String get quizNoHistory =>
      'இன்னும் வினாடி வினா முயற்சிகள் இல்லை. முதல் வினாடி வினாவை எடுத்து உங்கள் முன்னேற்றத்தைப் பாருங்கள்.';

  @override
  String quizBest(int percent) {
    return 'சிறந்த மதிப்பெண்: $percent%';
  }

  @override
  String quizAttempts(int count) {
    return '$count முயற்சிகள்';
  }

  @override
  String get quizReviewNote =>
      'ஒவ்வொரு பதிலுக்குப் பின் விளக்கங்கள் காட்டப்படும்.';

  @override
  String get quizReviewAnswers => 'பதில்களை மீள்பார்வை';

  @override
  String quizYourAnswer(String answer) {
    return 'உங்கள் பதில்: $answer';
  }

  @override
  String get quizExitTitle => 'வினாடி வினாவை விட்டு வெளியேறவா?';

  @override
  String get quizExitBody => 'உங்கள் தற்போதைய முயற்சி இழக்கப்படும்.';

  @override
  String get quizExitConfirm => 'வெளியேறு';

  @override
  String get quizExitStay => 'தொடரவும்';

  @override
  String get quizSelectAnswer => 'தொடர ஒரு பதிலைத் தேர்ந்தெடுங்கள்';

  @override
  String get emergencyTitle => 'அவசர உதவி';

  @override
  String get emergencyIntro =>
      'அழைக்க ஒரு உதவி எண்ணைத் தட்டுங்கள். அமைதியாக இருந்து துல்லியமான இருப்பிடத்தைத் தெரிவிக்கவும்.';

  @override
  String get emergencyDisclaimer =>
      'SAFELY ஒரு அவசரகால உதவி சேவை அல்ல. இது உதவியை அனுப்பாது, உங்கள் இருப்பிடத்தைக் கண்காணிக்காது, யாரையும் தொடர்பு கொள்ளாது. அவசரத்தில் உங்கள் போனில் நேரடியாக 112-ஐ அழையுங்கள்.';

  @override
  String emergencyCallTitle(String number) {
    return '$number-ஐ அழைக்கவா?';
  }

  @override
  String emergencyCallBody(String name, String number) {
    return 'நீங்கள் $name ($number)-ஐ அழைக்கப் போகிறீர்கள். இது உயிருக்கு ஆபத்தான அவசரம் இல்லையென்றால், பொருத்தமான உதவி எண்ணைப் பரிசீலிக்கவும்.';
  }

  @override
  String get emergencyCallConfirm => 'இப்போது அழை';

  @override
  String get emergencyTapToCall => 'அழைக்க தட்டுங்கள்';

  @override
  String get emergencyAvailable => '24x7';

  @override
  String get emergencyNote =>
      'அழைப்புகளை அரசு அல்லது அதிகாரப்பூர்வ உதவி குழுக்கள் கையாளுகின்றன; SAFELY அல்ல.';

  @override
  String get helpline112Name => 'ERSS அவசரகால உதவி';

  @override
  String get helpline112Purpose =>
      'இந்தியா முழுவதும் காவல்துறை, தீயணைப்பு, ஆம்புலன்ஸ் மற்றும் பிற உடனடி அவசரங்களுக்கு.';

  @override
  String get helpline181Name => 'பெண்கள் உதவி எண்';

  @override
  String get helpline181Purpose =>
      'வன்முறை, துன்புறுத்தல் அல்லது துயரில் உள்ள பெண்களுக்கு ஆதரவு.';

  @override
  String get helpline1098Name => 'குழந்தைகள் உதவி எண்';

  @override
  String get helpline1098Purpose =>
      'ஆபத்திலோ தேவையிலோ உள்ள குழந்தைகளுக்கு பராமரிப்பு மற்றும் பாதுகாப்பு.';

  @override
  String get helpline1930Name => 'இணைய மோசடி உதவி எண்';

  @override
  String get helpline1930Purpose =>
      'ஆன்லைன் நிதி மோசடியை விரைவாகப் புகாரளித்து பணப் பரிவர்த்தனையை முடக்க உதவும்.';

  @override
  String get helpline15100Name => 'NALSA சட்ட உதவி எண்';

  @override
  String get helpline15100Purpose =>
      'இலவச சட்ட உதவி, ஆலோசனை மற்றும் சட்ட சேவைகளை அணுகுதல்.';

  @override
  String get helpline14567Name => 'எல்டர் லைன்';

  @override
  String get helpline14567Purpose =>
      'மூத்த குடிமக்களுக்கு வழிகாட்டல், உணர்வு ஆதரவு மற்றும் பரிந்துரைகள்.';

  @override
  String get helpline1915Name => 'தேசிய நுகர்வோர் உதவி எண்';

  @override
  String get helpline1915Purpose =>
      'நுகர்வோர் புகார்கள், வழிகாட்டல் மற்றும் குறைதீர்வு.';

  @override
  String get helpline14416Name => 'Tele-MANAS';

  @override
  String get helpline14416Purpose => 'இலவச 24x7 மனநல ஆதரவு மற்றும் ஆலோசனை.';

  @override
  String get emergencyCategoryTitle => 'பிற அதிகாரப்பூர்வ உதவி எண்கள்';

  @override
  String get emergencyQuickTipTitle => 'அழைக்கும் முன்';

  @override
  String get emergencyQuickTip1 =>
      'உங்கள் துல்லியமான இருப்பிடம் அல்லது அருகிலுள்ள அடையாளத்தை அறிந்திருங்கள்.';

  @override
  String get emergencyQuickTip2 =>
      'என்ன நடந்தது, எத்தனை பேருக்கு உதவி தேவை என்று சொல்லுங்கள்.';

  @override
  String get emergencyQuickTip3 =>
      'மறு அழைப்பிற்காக தொலைபேசி இணைப்பைக் காலியாக வையுங்கள்.';

  @override
  String get emergencyNumberNotFound =>
      'டயலரைத் திறக்க முடியவில்லை. எண்ணை நேரடியாக அழைக்கவும்.';

  @override
  String get savedTitle => 'சேமித்தவை';

  @override
  String get savedSubtitle =>
      'விரைவாக மீள்பார்வைக்கு நீங்கள் சேமித்த தலைப்புகள்.';

  @override
  String get savedEmpty => 'இன்னும் சேமிப்புகள் இல்லை';

  @override
  String get savedEmptyBody =>
      'எந்தத் தலைப்பிலும் சேமி ஐகானைத் தட்டி, இணையமின்றி விரைவாக அணுக இங்கே சேமிக்கலாம்.';

  @override
  String get savedBrowse => 'தலைப்புகளை உலாவு';

  @override
  String get settingsTitle => 'அமைப்புகள்';

  @override
  String get settingsAppearance => 'தோற்றம்';

  @override
  String get settingsAppearanceSubtitle =>
      'வெளிச்சம், இருள் அல்லது சாதனத்தைப் பின்பற்றலாம்';

  @override
  String get settingsThemeSystem => 'சாதன இயல்பு';

  @override
  String get settingsThemeLight => 'வெளிச்சம்';

  @override
  String get settingsThemeDark => 'இருள்';

  @override
  String get settingsLanguage => 'மொழி';

  @override
  String get settingsLanguageSubtitle =>
      'மெனு, தலைப்புகள், வினாக்கள் மற்றும் குறிப்புகளுக்குப் பொருந்தும்';

  @override
  String get settingsEnglish => 'English';

  @override
  String get settingsTamil => 'தமிழ்';

  @override
  String get settingsNotifications => 'தினசரி பாதுகாப்பு நினைவூட்டல்';

  @override
  String get settingsNotificationsSubtitle =>
      'தினமும் காலை 9:00 மணிக்கு சிறிய குறிப்பு';

  @override
  String get settingsNotificationsOn => 'தினசரி நினைவூட்டல் திட்டமிடப்பட்டது';

  @override
  String get settingsNotificationsOff => 'தினசரி நினைவூட்டல் அணைக்கப்பட்டது';

  @override
  String get settingsNotificationsDenied =>
      'அறிவிப்பு அனுமதி வழங்கப்படவில்லை. சாதன அமைப்புகளில் இயக்கவும்.';

  @override
  String get settingsLearningProgress => 'கற்றல் முன்னேற்றம்';

  @override
  String get settingsLearningProgressSubtitle =>
      'முடிந்த தலைப்புகள், வினா முயற்சிகள் மற்றும் மதிப்பெண்களைப் பாருங்கள்';

  @override
  String get settingsAbout => 'SAFELY பற்றி';

  @override
  String get settingsPrivacy => 'தனியுரிமைக் கொள்கை';

  @override
  String get settingsDisclaimer => 'பொறுப்புத் துறப்பு';

  @override
  String settingsVersion(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String get settingsLegal => 'சட்டம் மற்றும் தகவல்';

  @override
  String get settingsDataNote => 'உங்கள் தரவு இந்த சாதனத்திலேயே இருக்கும்';

  @override
  String get progressTitle => 'கற்றல் முன்னேற்றம்';

  @override
  String get progressOverall => 'மொத்த நிறைவு';

  @override
  String get progressCompletedTopics => 'முடிந்த தலைப்புகள்';

  @override
  String get progressQuizAttempts => 'வினா முயற்சிகள்';

  @override
  String get progressBestScore => 'சிறந்த வினா மதிப்பெண்';

  @override
  String get progressBookmarks => 'சேமித்தவை';

  @override
  String get progressCategoriesStarted => 'தொடங்கிய பிரிவுகள்';

  @override
  String get progressContinue => 'கற்றலைத் தொடரவும்';

  @override
  String get progressNoActivity => 'இன்னும் முன்னேற்றம் இல்லை';

  @override
  String get progressNoActivityBody =>
      'ஒரு தலைப்பைத் திறக்கவும் அல்லது வினாடி வினா எடுக்கவும்; முன்னேற்றம் இங்கே தெரியும்.';

  @override
  String get progressExplore => 'தலைப்புகளை ஆராயுங்கள்';

  @override
  String get progressByCategory => 'பிரிவு வாரியான விவரம்';

  @override
  String progressCompletedCount(int completed, int total) {
    return '$completed/$total';
  }

  @override
  String get progressInsightTitle => 'தொடர்ந்து செல்லுங்கள்';

  @override
  String get progressInsightBody =>
      'சிறிய படிகள் கூடி பெரிய மாற்றம் தரும். இன்று ஒரு தலைப்பைப் படித்து வினாடி வினா எடுங்கள்.';

  @override
  String progressPercentValue(int percent) {
    return '$percent%';
  }

  @override
  String get aboutTitle => 'SAFELY பற்றி';

  @override
  String get aboutBody =>
      'SAFELY என்பது இந்திய மக்களுக்கான இலவச, இணையமின்றி இயங்கும் பாதுகாப்பு உரிமை விழிப்புணர்வு செயலி. 10 பாதுகாப்பு பிரிவுகளில் 40 நடைமுறை தலைப்புகளை ஆங்கிலம் மற்றும் தமிழில் விளக்குகிறது; 60 வினாக்கள் மற்றும் தினசரி பாதுகாப்பு குறிப்புகளும் உள்ளன. உள்ளடக்கம் இந்திய சட்டங்கள் மற்றும் அதிகாரப்பூர்வ ஆதாரங்களின் அடிப்படையில் அமைந்தது; ஒவ்வொரு தலைப்பிலும் கடைசியாகச் சரிபார்த்த தேதி உள்ளது.\n\nSAFELY ஒரு கல்வித் திட்டம். இது சட்டப் பிரதிநிதித்துவத்தையோ அவசரகால உதவியையோ வழங்காது. இலவச சட்ட உதவிக்கு NALSA 15100-ஐ அழையுங்கள். அவசரத்தில் 112-ஐ அழையுங்கள்.';

  @override
  String get privacyTitle => 'தனியுரிமைக் கொள்கை';

  @override
  String get privacyBody =>
      'SAFELY முழுவதும் இணையமின்றி இயங்குகிறது. இதற்கு கணக்கு தேவையில்லை; பின்தள சேவையுடன் இணையாது; உங்கள் தனிப்பட்ட தரவை சேகரிக்காது, அனுப்பாது, விற்காது.\n\nஉங்கள் மொழி, தோற்றம், அறிவிப்பு விருப்பம், சேமிப்புகள், வினா முடிவுகள் மற்றும் கற்றல் முன்னேற்றம் சாதனத்தில் உள்ள உள்ளூர் தரவுத்தளத்திலும் செயலி விருப்பங்களிலும் மட்டுமே சேமிக்கப்படும். தினசரி நினைவூட்டலை இயக்கினால், Android உங்கள் சாதனத்திலேயே உள்ளூர் அறிவிப்பைத் திட்டமிடும்.\n\nநீங்கள் உதவி எண்ணை அழைத்தாலோ அதிகாரப்பூர்வ இணைப்பைத் திறந்தாலோ, அந்தச் சேவையின் தனியுரிமை நடைமுறைகளின் கீழ் உங்கள் போனின் டயலர் அல்லது உலாவி அதைக் கையாளும். செயலித் தரவை அழிப்பது உள்ளூரில் சேமித்த அனைத்துத் தகவலையும் நீக்கும்.';

  @override
  String get disclaimerTitle => 'பொறுப்புத் துறப்பு';

  @override
  String get disclaimerBody =>
      'SAFELY பொதுவான சட்ட விழிப்புணர்வையும் பாதுகாப்பு கல்வியையும் மட்டுமே வழங்குகிறது; சட்ட ஆலோசனை அல்ல. சட்டங்கள், விதிகள், திட்டங்கள், உதவி எண்கள் மற்றும் நடைமுறைகள் மாறலாம். உள்ளடக்கம் கடைசியாக 23 டிசம்பர் 2026-இல் சரிபார்க்கப்பட்டது.\n\nதற்போதைய விவரங்களை அதிகாரப்பூர்வ ஆதாரங்கள் அல்லது தகுதியான வழக்கறிஞரிடம் எப்போதும் சரிபார்க்கவும். உதவி எண்களும் அவசரகால சேவைகளும் அரசு அல்லது பிற அதிகாரப்பூர்வ அமைப்புகளால் இயக்கப்படுகின்றன; SAFELY அழைப்புகளுக்கு பதிலளிக்காது, உதவியை அனுப்பாது. அவசரத்தில் 112-ஐ அழையுங்கள். இலவச சட்ட உதவிக்கு NALSA 15100-ஐ அழையுங்கள். உடனடி ஆபத்தில் இருந்தால் செயலிக்காகக் காத்திருக்க வேண்டாம்.';
}
