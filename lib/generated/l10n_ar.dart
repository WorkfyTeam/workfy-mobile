// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class SAr extends S {
  SAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'WorkBridge';

  @override
  String get appTitle => 'منصة WorkBridge';

  @override
  String get splashLoadingState1 => 'بدء WorkBridge';

  @override
  String get splashLoadingState2 => 'جاري إعداد التطبيق';

  @override
  String get splashLoadingState3 => 'التحقق من الصلاحيات';

  @override
  String get splashLoadingState4 => 'جاهز';

  @override
  String get splashLoadingStateDefault => 'جارٍ الإعداد...';

  @override
  String get loginSubtitle =>
      'مرحباً بعودتك! سجل الدخول للوصول إلى وظائفك، والخدمات';

  @override
  String get egyptPhoneCode => 'مصر (+20)';

  @override
  String get phoneOrEmailField => 'رقم الهاتف أو البريد إلكتروني';

  @override
  String get phoneOrEmailFieldHint => '01● ●●● ●●●● أو البريد الإلكتروني';

  @override
  String get emailExample => 'email@exmaple.com';

  @override
  String get yourEmail => 'your@email.com';

  @override
  String get emailAddress => 'عنوان البريد الإلكتروني';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get passwordField => 'كلمة المرور';

  @override
  String get enterYourPassword => 'أدخل كلمة المرور';

  @override
  String get confirmPasswordField => 'تأكيد كلمة المرور';

  @override
  String get createSecurePassword => 'أنشئ كلمة مرور آمنة';

  @override
  String get reEnterPassword => 'أعد إدخال كلمة المرور';

  @override
  String get errorEmailField => 'أدخل بريدًا إلكترونيًا صالحًا';

  @override
  String get errorConfirmPasswordField =>
      'يجب أن تكون كلمة المرور 8 أحرف على الأقل';

  @override
  String get errorFieldIsEmpty => 'لا يمكن ترك هذا الحقل فارغًا';

  @override
  String get errorPhoneOrEmailField =>
      'أدخل رقم هاتف أو بريدًا إلكترونيًا صالحًا';

  @override
  String get rememberCheckbox => 'تذكرني';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get login => 'الدخول';

  @override
  String get signup => 'تسجيل';

  @override
  String get next => 'التالي';

  @override
  String get continueLoginWithOptions => 'أو الإستمرار من خلال';

  @override
  String get continueSignupWithOptions => 'أو سجّل باستخدام';

  @override
  String get haveNoLoginAccount => 'ليس لديك حساب؟';

  @override
  String get haveLoginAccount => 'هل أنت مسجّل بالفعل؟';

  @override
  String get loginScreenFooterTerms =>
      'بتسجيل دخولك، أنت توافق على WorkBridge’s';

  @override
  String get signupScreenFooterTerms => 'بتسجيلك، أنت توافق على WorkBridge’s';

  @override
  String get termsOfService => 'إتفاقية الإستخدام';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String welcomeUser(String userName) {
    return 'أهلاً بعودتك، $userName!';
  }

  @override
  String get jobs => 'الوظائف';

  @override
  String get searchJobs => 'ابحث عن وظيفة، مهارة، أو شركة...';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get serverError => 'حدث خطأ في الاتصال بالسيرفر';

  @override
  String get networkError => 'يرجى التحقق من الاتصال بالإنترنت';

  @override
  String get changeLanguage => 'تغيير اللغة';

  @override
  String get notFoundRoute => 'يبدو أنك ضللت الطريق!';

  @override
  String step(int step, int finalStep) {
    return 'الخطوة $step من $finalStep';
  }

  @override
  String get step1 => 'بيانات اعتماد الحساب';

  @override
  String get step2 => 'اختر دورك';

  @override
  String get step3 => 'البيانات الشخصية';

  @override
  String get signupTitle1 => 'أنشئ حسابك';

  @override
  String get signupSubtitle1 =>
      'أدخل بياناتك لاكتشاف فرص العمل والوظائف في جميع أنحاء مصر.';

  @override
  String get signupTitle2 => 'كيف تخطط لاستخدام WorkBridge؟';

  @override
  String get signupSubtitle2 =>
      'اختر دورك الأساسي. يمكنك التفاعل مع الميزات الأخرى لاحقًا.';

  @override
  String get signupTitle3 => 'أكمل ملفك الشخصي';

  @override
  String get signupSubtitle3 =>
      'أخبرنا قليلاً عن نفسك لتتمكن من الوصول إلى فرص العمل المناسبة، والوظائف بدوام كامل، والورديات في جميع أنحاء مصر.';

  @override
  String get signupTitle3BusinessProfile => 'إعداد ملف النشاط التجاري';

  @override
  String get signupSubtitle3BusinessProfile =>
      'قدّم تفاصيل شركتك لنشر الوظائف، واكتشاف المواهب المصرية، وإدارة التوظيف في جميع المحافظات.';

  @override
  String get choosePath => 'اختر مسارك';

  @override
  String get workPathTitle => 'أريد العمل';

  @override
  String get workPathSubtitle => 'إذا كنت تبحث عن فرص عمل مرنة';

  @override
  String get hirePathTitle => 'أريد التوظيف';

  @override
  String get hirePathSubtitle => 'إذا كنت صاحب عمل أو مقاولًا';

  @override
  String get continueKeyword => 'متابعة';

  @override
  String get firstName => 'الاسم الأول';

  @override
  String get yourFirstName => 'اسمك الأول';

  @override
  String get lastName => 'اسم العائلة';

  @override
  String get yourLastName => 'اسم عائلتك';

  @override
  String get errorNameField => 'الاسم غير صالح';

  @override
  String get nextSignupStep => 'التالي: أكمل بعض التفاصيل';

  @override
  String get errorCouldNotConnect => 'خطأ: تعذّر الاتصال';

  @override
  String get makeSureInternetConnection =>
      'تحقق من اتصالك بالإنترنت وحاول مرة أخرى';

  @override
  String get error => 'خطأ';

  @override
  String get whatWeCallYouSignup => 'بماذا نناديك؟';

  @override
  String get passwordStrength => 'قوة كلمة المرور';

  @override
  String get passwordRuleMinLength => '8 أحرف فأكثر';

  @override
  String get passwordRuleNumberOrSymbol => 'يحتوي على رقم أو رمز';

  @override
  String get passwordRuleUpperAndLower => 'أحرف كبيرة وصغيرة';

  @override
  String get home => 'الرئيسية';

  @override
  String get saved => 'المحفوظات';

  @override
  String get applications => 'الطلبات';

  @override
  String get messages => 'الرسائل';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get completeYourProfile => 'أكمل ملفك الشخصي';

  @override
  String get basicInformation => 'المعلومات الأساسية';

  @override
  String get preferencesSkills => 'التفضيلات والمهارات';

  @override
  String get jobPreferencesSkills => 'تفضيلات الوظائف والمهارات';

  @override
  String get jobPreferencesSkillsSubtitle =>
      'بما في ذلك المجالات والمهارات التي أتقنتها في كل مجال.';

  @override
  String get selectSkills => 'اختر المهارات';

  @override
  String get jobTypesPreferred => 'أنواع الوظائف المفضلة';

  @override
  String get yourSkills => 'مهاراتك';

  @override
  String get noSkillsSelectedPrompt =>
      'لم تختر أي مهارات بعد. اضغط أدناه لاختيار المهارات المتاحة.';

  @override
  String get requiredDocuments => 'المستندات المطلوبة';

  @override
  String get uploadDocuments => 'رفع المستندات';

  @override
  String get requiredDocumentsSubtitle => 'يرجى رفع صور واضحة للتحقق من هويتك';

  @override
  String get nationalIDCard => 'بطاقة الرقم القومي';

  @override
  String get uploadID => 'ارفع بطاقة الهوية';

  @override
  String get criminalRecord => 'السجل الجنائي';

  @override
  String get uploadFile => 'رفع ملف';

  @override
  String get supportedFormats =>
      'الصيغ المدعومة: JPG وPNG وPDF (بحد أقصى 5MB لكل ملف)';

  @override
  String get city => 'المدينة';

  @override
  String get selectYourLocation => 'اختر موقعك';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get gender => 'الجنس';

  @override
  String get selectYourGender => 'اختر جنسك';

  @override
  String get mainSkill => 'المهارة الرئيسية';

  @override
  String skill(Object skillNum) {
    return 'المهارة $skillNum';
  }

  @override
  String get addAnotherSkill => 'أضف مهارة أخرى';

  @override
  String get dateOfBirth => 'تاريخ الميلاد';

  @override
  String get save => 'حفظ';

  @override
  String get skipForNow => 'تخطي الآن';

  @override
  String get networkConnectionError => 'خطأ في الاتصال بالشبكة';

  @override
  String get somethingWentWrong => 'حدث خطأ ما';

  @override
  String get applicationSent => 'تم إرسال الطلب';

  @override
  String get jobDetailsAndApply => 'تفاصيل الوظيفة والتقديم';

  @override
  String get totalRequestedForPosition => 'إجمالي المطلوب لهذه الوظيفة';

  @override
  String get aboutTheJob => 'نبذة عن الوظيفة';

  @override
  String get noAvailableDescriptionForJob =>
      'لم يُقدَّم وصف لهذا الدور الوظيفي.';

  @override
  String get applyForPosition => 'تقدّم لهذه الوظيفة';

  @override
  String get sendApplication => 'إرسال الطلب';

  @override
  String get youAreAllSet => 'أنت جاهز تمامًا!';

  @override
  String get backToHome => 'العودة إلى الصفحة الرئيسية';

  @override
  String yourApplicationForJobRecorded(String jobTitle) {
    return 'تم تسجيل طلبك لوظيفة $jobTitle.';
  }

  @override
  String get postJob => 'نشر الوظيفة';

  @override
  String get postAJob => 'نشر وظيفة';

  @override
  String get findYourNextGreatHire => 'اعثر على موظفك المثالي القادم';

  @override
  String get shareDetailsAndReachCandidates =>
      'شارك تفاصيل الوظيفة وتواصل مع المرشحين المؤهلين.';

  @override
  String get verificationRequiredTitle => 'مطلوب توثيق الحساب';

  @override
  String get verificationRequiredBannerMessage =>
      'توثيق الحساب مطلوب قبل نشر الوظائف. قم برفع مستندات التحقق لتوثيق حسابك.';

  @override
  String get verificationRequiredDialogMessage =>
      'يجب توثيق حساب عملك لنشر الوظائف. يرجى رفع مستندات التحقق للمتابعة.';

  @override
  String get uploadDocumentsAction => 'رفع المستندات';

  @override
  String get cancel => 'إلغاء';

  @override
  String get basicInfoSection => 'المعلومات الأساسية';

  @override
  String get jobTitle => 'المسمى الوظيفي';

  @override
  String get jobTitleHint => 'مثال: مصمم منتجات';

  @override
  String get jobTitleMinLengthError =>
      'يجب أن يكون المسمى الوظيفي 3 أحرف على الأقل';

  @override
  String get jobTypeLabel => 'نوع الوظيفة';

  @override
  String get jobTypePartTime => 'دوام جزئي';

  @override
  String get jobTypeTemp => 'مؤقت';

  @override
  String get jobTypeSide => 'عمل جانبي';

  @override
  String get jobTypeInformalFullTime => 'دوام كامل (غير رسمي)';

  @override
  String get jobDescription => 'الوصف الوظيفي';

  @override
  String get jobDescriptionHint => 'صف الدور الوظيفي والمسؤوليات والمتطلبات...';

  @override
  String get jobDescriptionRequiredError => 'الوصف الوظيفي مطلوب';

  @override
  String get locationLabel => 'العنوان';

  @override
  String get locationHint => 'مثال: القاهرة أو عن بُعد';

  @override
  String get locationRequiredError => 'العنوان مطلوب';

  @override
  String get requiredSkillsSection => 'المهارات المطلوبة';

  @override
  String get skillsLoadFailed => 'تعذر تحميل المهارات. يرجى المحاولة مرة أخرى.';

  @override
  String get noSkillsAvailable => 'لا توجد مهارات متاحة.';

  @override
  String get selectAtLeastOneSkill => 'يرجى اختيار مهارة واحدة على الأقل';

  @override
  String get compensationAndPositionsSection => 'الأجر وعدد الوظائف';

  @override
  String get payMinLabel => 'الحد الأدنى للأجر (ج.م)';

  @override
  String get payMaxLabel => 'الحد الأقصى للأجر (ج.م)';

  @override
  String get payMinHint => 'مثال: 5000';

  @override
  String get payMaxHint => 'مثال: 8000';

  @override
  String get enterValidNumberError => 'أدخل رقمًا صحيحًا';

  @override
  String get payNonNegativeError => 'يجب أن يكون 0 أو أكثر';

  @override
  String get payMaxLessThanMinError => 'يجب أن يكون ≥ الحد الأدنى';

  @override
  String get payPeriodLabel => 'فترة الأجر';

  @override
  String get payPeriodHour => 'بالساعة';

  @override
  String get payPeriodDay => 'باليوم';

  @override
  String get payPeriodWeek => 'بالأسبوع';

  @override
  String get payPeriodMonth => 'بالشهر';

  @override
  String get payPeriodProject => 'بالمشروع';

  @override
  String get positionsCountLabel => 'عدد الوظائف المتاحة';

  @override
  String get positionsCountMinError => 'مطلوب وظيفة واحدة على الأقل';

  @override
  String get scheduleSection => 'الجدول الزمني';

  @override
  String get startDateLabel => 'تاريخ البدء';

  @override
  String get endDateLabel => 'تاريخ الانتهاء (اختياري)';

  @override
  String get selectDateHint => 'اختر التاريخ';

  @override
  String get clearEndDateTooltip => 'مسح تاريخ الانتهاء';

  @override
  String get endDateBeforeStartError =>
      'يجب أن يكون تاريخ الانتهاء في أو بعد تاريخ البدء';

  @override
  String get jobPostedSuccess => 'تم نشر الوظيفة بنجاح!';

  @override
  String get hello => 'مرحبًا';

  @override
  String get myPostedJobs => 'وظائفي المنشورة';

  @override
  String get exploreOpportunities => 'استكشف الفرص';

  @override
  String get publicJobsFeedComingSoon => 'قريبًا: موجز الوظائف العام!';

  @override
  String get weCurrentlyExpandingJobMarketplaceForJobSeekers =>
      'نعمل حاليًا على توسيع سوق الوظائف للباحثين عن عمل.';

  @override
  String get noJobsPostedYet => 'لم تنشر أي وظائف بعد.';

  @override
  String currentlyAppliedCount(int applicationsCount) {
    return 'الطلبات المقدمة حاليًا: $applicationsCount';
  }

  @override
  String get due => 'مستحق';

  @override
  String get posted => 'تم النشر';

  @override
  String get noAppliesYet => 'لا توجد طلبات تقديم بعد';

  @override
  String get myApplications => 'طلباتي';

  @override
  String get postedJobsAndApplicants => 'الوظائف المنشورة والمتقدمين';

  @override
  String get selectJobToViewApplicants =>
      'حدد وظيفة لعرض طلبات المرشحين وإدارتها.';

  @override
  String get noApplicationsFound => 'لم يتم العثور على طلبات';

  @override
  String get noApplicationsFoundSub =>
      'لم تقم بتقديم أي طلبات تناسب هذا التصفية.';

  @override
  String get noApplicantsFound => 'لم يتم العثور على متقدمين';

  @override
  String get noApplicantsFoundSub =>
      'لا يوجد مرشحون يطابقون هذا التصفية لهذه الوظيفة.';

  @override
  String get withdrawApplication => 'سحب الطلب';

  @override
  String get withdrawApplicationConfirmTitle => 'سحب الطلب؟';

  @override
  String get withdrawApplicationConfirmMessage =>
      'هل أنت متأكد من رغبتك في سحب طلبك لهذه الوظيفة؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get withdrawSuccess => 'تم سحب الطلب بنجاح';

  @override
  String get statusApplied => 'تم التقديم';

  @override
  String get statusAccepted => 'مقبول';

  @override
  String get statusRejected => 'مرفوض';

  @override
  String get statusWithdrawn => 'منسحب';

  @override
  String get statusCompleted => 'مكتمل';

  @override
  String get accept => 'قبول';

  @override
  String get reject => 'رفض';

  @override
  String get acceptApplicantConfirmTitle => 'قبول المتقدم؟';

  @override
  String get acceptApplicantConfirmMessage =>
      'هل أنت متأكد من قبول هذا المرشح لهذه الوظيفة؟';

  @override
  String get rejectApplicantConfirmTitle => 'رفض المتقدم؟';

  @override
  String get rejectApplicantConfirmMessage =>
      'هل أنت متأكد من رفض طلب هذا المرشح؟';

  @override
  String get contactCandidate => 'التواصل مع المرشح (عبر البريد)';

  @override
  String get applicantProfile => 'ملف المتقدم';

  @override
  String get availabilitySchedule => 'جدول التفرغ';

  @override
  String get applicationTimeline => 'الجدول الزمني للطلب';

  @override
  String get allJobs => 'جميع الوظائف';

  @override
  String get myPostedJobsOnly => 'وظائفي المنشورة';

  @override
  String get previousPage => 'السابق';

  @override
  String get nextPage => 'التالي';

  @override
  String pageInfo(int currentPage, int totalPages) {
    return 'صفحة $currentPage من $totalPages';
  }

  @override
  String get bio => 'السيرة الذاتية';

  @override
  String get noBioAddedYet => 'لم تتم إضافة سيرة ذاتية بعد';

  @override
  String get editBio => 'تعديل السيرة الذاتية';

  @override
  String get businessName => 'اسم النشاط التجاري';

  @override
  String get businessNameLengthError =>
      'يجب ألا يقل اسم النشاط التجاري عن حرفين';

  @override
  String get businessDetails => 'تفاصيل النشاط التجاري';

  @override
  String get industry => 'المجال';

  @override
  String get appPreferences => 'تفضيلات التطبيق';

  @override
  String get darkMode => 'الوضع الليلي';

  @override
  String get arabic => 'العربية';

  @override
  String get english => 'الإنجليزية';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get logoutConfirmTitle => 'تسجيل الخروج؟';

  @override
  String get logoutConfirmMessage =>
      'هل أنت متأكد من رغبتك في تسجيل الخروج من حسابك؟';

  @override
  String get user => 'مستخدم';

  @override
  String get businessOwner => 'صاحب عمل';

  @override
  String get jobSeeker => 'باحث عن عمل';

  @override
  String get notSpecified => 'غير محدد';

  @override
  String get theme => 'المظهر';

  @override
  String get light => 'فاتح';

  @override
  String get dark => 'داكن';

  @override
  String get system => 'النظام';

  @override
  String get language => 'اللغة';

  @override
  String get jobDetails => 'تفاصيل الوظيفة';

  @override
  String viewApplicants(int count) {
    return 'عرض المتقدمين ($count)';
  }

  @override
  String get chatPrototype => 'محادثة (تجريبية)';

  @override
  String get homeServicePathTitle => 'أحتاج إلى خدمة منزلية';

  @override
  String get homeServicePathSubtitle =>
      'انشر مشكلة صيانة في منزلك واختر الفني الأنسب لإصلاحها.';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountConfirmTitle => 'حذف حسابك';

  @override
  String get deleteAccountConfirmMessage =>
      'هل أنت متأكد من حذف حسابك نهائياً؟';

  @override
  String get allPosts => 'كل المنشورات';

  @override
  String get homeServices => 'خدمات منزلية';

  @override
  String get applyForRepair => 'تقديم على الخدمة';

  @override
  String get repairDetails => 'تفاصيل الخدمة';

  @override
  String get noRepairsPostedYet => 'لا توجد خدمات منزلية أو إصلاحات حالياً.';

  @override
  String get postedBy => 'تم النشر بواسطة';

  @override
  String get myRepairs => 'إصلاحاتي';

  @override
  String get myServices => 'خدماتي';

  @override
  String get postRepairRequest => 'نشر طلب إصلاح';

  @override
  String get verificationRequiredRepair => 'التحقق مطلوب';

  @override
  String get verificationRequiredRepairMessage =>
      'يجب التحقق من حسابك قبل نشر طلبات الإصلاح.';

  @override
  String get uploadDocumentsActionRepair => 'رفع المستندات';

  @override
  String get repairTitleLengthError => 'يجب أن يكون العنوان من 3 إلى 120 حرفاً';

  @override
  String get selectRepairSkill => 'اختر مهارة واحدة';

  @override
  String get repairSkillsHint =>
      'اختر حتى 10 مهارات لمساعدتنا في تحديد الفني المناسب.';

  @override
  String get repairSkillSearchHint => 'ابحث عن مهارات';

  @override
  String get repairSkillLimitReached => 'يمكنك إضافة 10 مهارات كحد أقصى.';

  @override
  String addRepairSkill(String skill) {
    return 'إضافة \"$skill\"';
  }

  @override
  String get repairSkillAdded => 'تمت إضافة المهارة';

  @override
  String get repairNoMatchingSkills => 'لا توجد مهارات مطابقة.';

  @override
  String get repairDescriptionError => 'الوصف مطلوب ولا يتجاوز 2000 حرف';

  @override
  String get repairLocationRequired => 'العنوان مطلوب';

  @override
  String get repairBudgetNumberError => 'أدخل رقماً يساوي صفراً أو أكبر';

  @override
  String get repairBudgetRangeError =>
      'يجب أن يكون أكبر من أو يساوي الحد الأدنى';

  @override
  String get repairContactPhoneHelper => 'سيظل مخفياً حتى يتم قبول العامل.';

  @override
  String get repairPostedSuccess => 'تم نشر طلب الإصلاح بنجاح';

  @override
  String get repairUpdatedSuccess => 'تم تحديث طلب الإصلاح بنجاح';

  @override
  String get noRepairRequestsYet => 'لا توجد طلبات إصلاح بعد.';

  @override
  String get editRepairRequest => 'تعديل طلب الإصلاح';

  @override
  String get cancelRepairRequest => 'إلغاء الطلب';

  @override
  String viewApplicantsCount(Object count) {
    return 'عرض المتقدمين ($count)';
  }

  @override
  String get comingNextPhase => 'متاح في المرحلة القادمة';

  @override
  String get homeRepairs => 'صيانة منزلية';

  @override
  String get jobApplications => 'طلبات الوظائف';

  @override
  String get repairApplications => 'طلبات الصيانة';

  @override
  String get applyForRepairAction => 'تقديم على الخدمة';

  @override
  String get alreadyAppliedRepair => 'لقد قدمت بالفعل على طلب الصيانة هذا.';

  @override
  String get withdrawRepairApplicationConfirmTitle => 'سحب الطلب؟';

  @override
  String get withdrawRepairApplicationConfirmMessage =>
      'هل أنت متأكد من رغبتك في سحب طلبك لخدمة الصيانة هذه؟';

  @override
  String get withdrawAcceptedServiceTitle => 'الانسحاب من هذه الخدمة؟';

  @override
  String get withdrawAcceptedServiceMessage =>
      'هل أنت متأكد من رغبتك في الانسحاب من هذه الخدمة المقبولة؟ سيتم إخطار صاحب المنزل.';

  @override
  String get phoneCopied => 'تم نسخ رقم الهاتف إلى الحافظة!';

  @override
  String get callHomeowner => 'الاتصال بالعميل';

  @override
  String get copyPhone => 'نسخ رقم الهاتف';

  @override
  String get contactInformation => 'معلومات الاتصال';

  @override
  String get newLabel => 'جديد';

  @override
  String reviewsCount(Object count) {
    return '($count تقييم)';
  }

  @override
  String get noRepairApplicationsFound =>
      'لم يتم العثور على طلبات صيانة لهذا التصفية.';

  @override
  String get filterRepairs => 'تصفية الخدمات';

  @override
  String get minBudgetLabel => 'الحد الأدنى للميزانية (ج.م)';

  @override
  String get clearFilters => 'مسح التصفية';

  @override
  String get applyFilters => 'تطبيق التصفية';

  @override
  String get submitReview => 'إرسال التقييم';

  @override
  String get rateYourExperience => 'قَيِّم تجربتك (1 - 5 نجوم):';

  @override
  String get writeCommentsFeedback => 'اكتب ملاحظاتك أو تقييمك (اختياري)...';

  @override
  String get reviewSubmittedSuccess => 'تم إرسال التقييم بنجاح!';

  @override
  String get reviewWorker => 'تقييم الفني';

  @override
  String get reviewHomeowner => 'تقييم العميل';

  @override
  String get userReviews => 'تقييمات المستخدم';

  @override
  String reviewsTotal(Object count) {
    return 'إجمالي $count تقييم';
  }

  @override
  String get noReviewsYet => 'لا توجد تقييمات بعد';

  @override
  String get myRatingsReviews => 'تقييماتي وآرائي';

  @override
  String get viewPublicHomeownerReviews => 'عرض تقييماتك العامة كعميل';

  @override
  String get accountVerified => 'الحساب موثّق';

  @override
  String get uploadVerificationDocuments => 'رفع مستندات التوثيق';

  @override
  String get acceptApplicantConfirmContent =>
      'قبول هذا الفني سيقوم بتعيين طلب الصيانة له ورفض بقية المتقدمين تلقائيًا.';

  @override
  String get homeowner => 'صاحب منزل';

  @override
  String get myProfile => 'ملفي الشخصي';

  @override
  String get skills => 'المهارات';

  @override
  String copiedEmailToClipboard(String email) {
    return 'تم نسخ البريد الإلكتروني ($email) إلى الحافظة';
  }

  @override
  String get noEmailAvailable => 'لا يوجد بريد إلكتروني متاح';

  @override
  String get sunday => 'الأحد';

  @override
  String get monday => 'الإثنين';

  @override
  String get tuesday => 'الثلاثاء';

  @override
  String get wednesday => 'الأربعاء';

  @override
  String get thursday => 'الخميس';

  @override
  String get friday => 'الجمعة';

  @override
  String get saturday => 'السبت';

  @override
  String dayNumber(int day) {
    return 'اليوم $day';
  }

  @override
  String get jobApplicants => 'المتقدمون للوظيفة';

  @override
  String get deleteJobConfirmTitle => 'حذف الوظيفة؟';

  @override
  String deleteJobConfirmMessage(String jobTitle) {
    return 'هل أنت متأكد من حذف \"$jobTitle\"؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get delete => 'حذف';

  @override
  String get deleteJobTooltip => 'حذف الوظيفة';

  @override
  String get jobDeletedSuccess => 'تم حذف الوظيفة بنجاح';

  @override
  String get postJobEmptySubtitle => 'انشر وظيفة لبدء استقبال طلبات المتقدمين.';

  @override
  String get jobStatusOpen => 'مفتوحة';

  @override
  String get jobStatusFilled => 'مكتملة';

  @override
  String get jobStatusClosed => 'مغلقة';

  @override
  String applicantsCountLabel(int count) {
    return '$count متقدم';
  }

  @override
  String get viewApplicantsLabel => 'عرض المتقدمين';

  @override
  String get applicationDetails => 'تفاصيل الطلب';

  @override
  String get jobPosition => 'المسمى الوظيفي';

  @override
  String submittedOnDate(String date) {
    return 'تم التقديم في $date';
  }

  @override
  String decisionLabel(String status) {
    return 'القرار: $status';
  }

  @override
  String updatedOnDate(String date) {
    return 'تم التحديث في $date';
  }

  @override
  String get contactBusiness => 'التواصل مع صاحب العمل';

  @override
  String get pickFromGallery => 'اختيار من المعرض';

  @override
  String get captureWithCamera => 'التقاط بالكاميرا';

  @override
  String get tryMockPhoto => 'تجربة صورة افتراضية';

  @override
  String get sampleImageLoadError => 'تعذر تحميل الصورة التجريبية.';

  @override
  String get photoPickerUnavailable =>
      'منتقي الصور غير متاح. أعد تشغيل التطبيق وحاول مرة أخرى.';

  @override
  String get photoPickerOpenError => 'تعذر فتح منتقي الصور.';

  @override
  String get nationalIdFront => 'الرقم القومي (الوجه الأمامي)';

  @override
  String get nationalIdBack => 'الرقم القومي (الوجه الخلفي)';

  @override
  String missingDocumentsError(String docs) {
    return 'يرجى رفع جميع المستندات المطلوبة. الناقص: $docs.';
  }

  @override
  String get documentUploadedSuccess => 'تم رفع المستند بنجاح';

  @override
  String get documentAlreadyUploaded => 'تم رفع المستند بالفعل.';

  @override
  String get uploadIdFrontSubtitle => 'ارفع الوجه الأمامي لبطاقة الهوية';

  @override
  String get uploadIdBackSubtitle => 'ارفع الوجه الخلفي لبطاقة الهوية';

  @override
  String get uploadCriminalRecordSubtitle => 'ارفع شهادة فيش وتشبيه حديثة';

  @override
  String get photoSelected => 'تم اختيار الصورة';

  @override
  String get removePhoto => 'إزالة الصورة';

  @override
  String get businessNameHint => 'مثال: شركة النور للتقنية';

  @override
  String get industryHint => 'مثال: التقنية، التجزئة، الضيافة';

  @override
  String get repairTitleLabel => 'ما الخدمة التي تحتاجها؟';

  @override
  String get repairDescriptionLabel => 'الوصف';

  @override
  String get skillRequiredLabel => 'المهارة *';

  @override
  String get budgetMinLabel => 'الحد الأدنى للميزانية (ج.م)';

  @override
  String get budgetMaxLabel => 'الحد الأقصى للميزانية (ج.م)';

  @override
  String get budgetLabel => 'الميزانية';

  @override
  String get contactPhoneLabel => 'رقم هاتف التواصل';

  @override
  String get markAsCompletedQuestion => 'تحديد كمكتمل؟';

  @override
  String get markAsCompletedMessage =>
      'تأكيد الإكمال يتيح لك وللعامل إضافة تقييم.';

  @override
  String get markAsCompleted => 'تحديد كمكتمل';

  @override
  String get repairMarkedCompletedSuccess => 'تم تحديد طلب الصيانة كمكتمل!';

  @override
  String get repairCancelledSuccess => 'تم إلغاء طلب الخدمة.';

  @override
  String get cancelRequestConfirmTitle => 'إلغاء الطلب؟';

  @override
  String get cancelRequestConfirmMessage =>
      'لا يمكن إعادة فتح هذا الطلب بعد إلغائه.';

  @override
  String get keepRequest => 'إبقاء';

  @override
  String get unableToLoadRepairs => 'تعذر تحميل طلبات الصيانة';

  @override
  String applicationsCount(int count) {
    return '$count طلبات';
  }

  @override
  String get minBudgetHint => 'مثال: 200';

  @override
  String reviewsCountLabel(int count) {
    return '$count تقييم';
  }

  @override
  String get viewReviews => 'عرض التقييمات';

  @override
  String get repairStatusOpen => 'مفتوح';

  @override
  String get repairStatusAssigned => 'مُعيّن';

  @override
  String get repairStatusCompleted => 'مكتمل';

  @override
  String get repairStatusCancelled => 'ملغي';

  @override
  String get version => 'إصدار التطبيق';

  @override
  String get introSkip => 'تخطي';

  @override
  String get introNext => 'التالي';

  @override
  String get introGetStarted => 'ابدأ الآن';

  @override
  String get introSlide1Title => 'مرحباً بك في WorkBridge';

  @override
  String get introSlide1Subtitle =>
      'المنصة الشاملة التي تجمع بين الباحثين عن عمل، وأصحاب الأعمال، وطالبي الخدمات بسهولة وأمان.';

  @override
  String get introSlide2Title => 'اكتشف الفرص والوظائف';

  @override
  String get introSlide2Subtitle =>
      'اعثر على وظائف دائمة أو أعمال حرة مرنة تناسب مهاراتك وموقعك بدقة.';

  @override
  String get introSlide3Title => 'إصلاحات سريعة وموثوقة';

  @override
  String get introSlide3Subtitle =>
      'اطلب فنيين موثوقين لإصلاحات المنزل والمكتب أو قدم خدماتك الاحترافية في أي وقت.';

  @override
  String get badgeConnected => 'متصل';

  @override
  String get badgeExploreJobs => 'استكشف الوظائف';

  @override
  String get badgeVerifiedTechs => 'فنيون موثقون';

  @override
  String get badgeSecure => 'آمن';

  @override
  String get badgeFastGigs => 'فرص سريعة';

  @override
  String get badgeQualityRepair => 'إصلاح عالي الجودة';
}
