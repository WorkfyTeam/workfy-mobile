// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'l10n_ar.dart';
import 'l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of S
/// returned by `S.of(context)`.
///
/// Applications need to include `S.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: S.localizationsDelegates,
///   supportedLocales: S.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the S.supportedLocales
/// property.
abstract class S {
  S(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static S of(BuildContext context) {
    return Localizations.of<S>(context, S)!;
  }

  static const LocalizationsDelegate<S> delegate = _SDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'WorkBridge'**
  String get appName;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'WorkBridge Platform'**
  String get appTitle;

  /// No description provided for @splashLoadingState1.
  ///
  /// In en, this message translates to:
  /// **'Starting WorkBridge'**
  String get splashLoadingState1;

  /// No description provided for @splashLoadingState2.
  ///
  /// In en, this message translates to:
  /// **'Loading app configuration'**
  String get splashLoadingState2;

  /// No description provided for @splashLoadingState3.
  ///
  /// In en, this message translates to:
  /// **'Checking credentials'**
  String get splashLoadingState3;

  /// No description provided for @splashLoadingState4.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get splashLoadingState4;

  /// No description provided for @splashLoadingStateDefault.
  ///
  /// In en, this message translates to:
  /// **'Initializing...'**
  String get splashLoadingStateDefault;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back! Sign in to access your jobs, gigs, and services'**
  String get loginSubtitle;

  /// No description provided for @egyptPhoneCode.
  ///
  /// In en, this message translates to:
  /// **'Egypt (+20)'**
  String get egyptPhoneCode;

  /// No description provided for @phoneOrEmailField.
  ///
  /// In en, this message translates to:
  /// **'Phone number or email'**
  String get phoneOrEmailField;

  /// No description provided for @phoneOrEmailFieldHint.
  ///
  /// In en, this message translates to:
  /// **'01● ●●● ●●●● or email'**
  String get phoneOrEmailFieldHint;

  /// No description provided for @emailExample.
  ///
  /// In en, this message translates to:
  /// **'email@exmaple.com'**
  String get emailExample;

  /// No description provided for @yourEmail.
  ///
  /// In en, this message translates to:
  /// **'your@email.com'**
  String get yourEmail;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @passwordField.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordField;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterYourPassword;

  /// No description provided for @confirmPasswordField.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordField;

  /// No description provided for @createSecurePassword.
  ///
  /// In en, this message translates to:
  /// **'Create a secure password'**
  String get createSecurePassword;

  /// No description provided for @reEnterPassword.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get reEnterPassword;

  /// No description provided for @errorEmailField.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get errorEmailField;

  /// No description provided for @errorConfirmPasswordField.
  ///
  /// In en, this message translates to:
  /// **'Password must be 8 length'**
  String get errorConfirmPasswordField;

  /// No description provided for @errorFieldIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'This field can\'t be empty'**
  String get errorFieldIsEmpty;

  /// No description provided for @errorPhoneOrEmailField.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number or email'**
  String get errorPhoneOrEmailField;

  /// No description provided for @rememberCheckbox.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get rememberCheckbox;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get login;

  /// No description provided for @signup.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signup;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @continueLoginWithOptions.
  ///
  /// In en, this message translates to:
  /// **'OR CONTINUE WITH'**
  String get continueLoginWithOptions;

  /// No description provided for @continueSignupWithOptions.
  ///
  /// In en, this message translates to:
  /// **'OR SIGN UP WITH'**
  String get continueSignupWithOptions;

  /// No description provided for @haveNoLoginAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get haveNoLoginAccount;

  /// No description provided for @haveLoginAccount.
  ///
  /// In en, this message translates to:
  /// **'Already Registered?'**
  String get haveLoginAccount;

  /// No description provided for @loginScreenFooterTerms.
  ///
  /// In en, this message translates to:
  /// **'By logging in, you agree to WorkBridge’s'**
  String get loginScreenFooterTerms;

  /// No description provided for @signupScreenFooterTerms.
  ///
  /// In en, this message translates to:
  /// **'By signing up, you agree to WorkBridge’s'**
  String get signupScreenFooterTerms;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @welcomeUser.
  ///
  /// In en, this message translates to:
  /// **'Welcome back, {userName}!'**
  String welcomeUser(String userName);

  /// No description provided for @jobs.
  ///
  /// In en, this message translates to:
  /// **'Jobs'**
  String get jobs;

  /// No description provided for @searchJobs.
  ///
  /// In en, this message translates to:
  /// **'Search jobs, skills, or companies...'**
  String get searchJobs;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'A server error occurred'**
  String get serverError;

  /// No description provided for @networkError.
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection'**
  String get networkError;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get changeLanguage;

  /// No description provided for @notFoundRoute.
  ///
  /// In en, this message translates to:
  /// **'Looks like you got lost!'**
  String get notFoundRoute;

  /// No description provided for @step.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {finalStep}'**
  String step(int step, int finalStep);

  /// No description provided for @step1.
  ///
  /// In en, this message translates to:
  /// **'Account Credentials'**
  String get step1;

  /// No description provided for @step2.
  ///
  /// In en, this message translates to:
  /// **'Select Your Role'**
  String get step2;

  /// No description provided for @step3.
  ///
  /// In en, this message translates to:
  /// **'Personal Details'**
  String get step3;

  /// No description provided for @signupTitle1.
  ///
  /// In en, this message translates to:
  /// **'Create Your Account'**
  String get signupTitle1;

  /// No description provided for @signupSubtitle1.
  ///
  /// In en, this message translates to:
  /// **'Enter your credentials to discover gigs and jobs across Egypt.'**
  String get signupSubtitle1;

  /// No description provided for @signupTitle2.
  ///
  /// In en, this message translates to:
  /// **'How do you plan to use WorkBridge?'**
  String get signupTitle2;

  /// No description provided for @signupSubtitle2.
  ///
  /// In en, this message translates to:
  /// **'Select your primary role. You can interact with other features later.'**
  String get signupSubtitle2;

  /// No description provided for @signupTitle3.
  ///
  /// In en, this message translates to:
  /// **'Complete Your Profile'**
  String get signupTitle3;

  /// No description provided for @signupSubtitle3.
  ///
  /// In en, this message translates to:
  /// **'Tell us a bit about yourself to unlock matched gigs, full-time jobs, and shifts across Egypt.'**
  String get signupSubtitle3;

  /// No description provided for @signupTitle3BusinessProfile.
  ///
  /// In en, this message translates to:
  /// **'Set Up Business Profile'**
  String get signupTitle3BusinessProfile;

  /// No description provided for @signupSubtitle3BusinessProfile.
  ///
  /// In en, this message translates to:
  /// **'Provide your company details to post jobs, discover Egyptian talent, and manage hiring across all governorates.'**
  String get signupSubtitle3BusinessProfile;

  /// No description provided for @choosePath.
  ///
  /// In en, this message translates to:
  /// **'Choose your path'**
  String get choosePath;

  /// No description provided for @workPathTitle.
  ///
  /// In en, this message translates to:
  /// **'I Want to Work'**
  String get workPathTitle;

  /// No description provided for @workPathSubtitle.
  ///
  /// In en, this message translates to:
  /// **'If you are seeking a flexible job opportunities'**
  String get workPathSubtitle;

  /// No description provided for @hirePathTitle.
  ///
  /// In en, this message translates to:
  /// **'I Want to Hire'**
  String get hirePathTitle;

  /// No description provided for @hirePathSubtitle.
  ///
  /// In en, this message translates to:
  /// **'If you are a Business owner or a Contractor'**
  String get hirePathSubtitle;

  /// No description provided for @continueKeyword.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueKeyword;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get firstName;

  /// No description provided for @yourFirstName.
  ///
  /// In en, this message translates to:
  /// **'Your first name'**
  String get yourFirstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get lastName;

  /// No description provided for @yourLastName.
  ///
  /// In en, this message translates to:
  /// **'Your last name'**
  String get yourLastName;

  /// No description provided for @errorNameField.
  ///
  /// In en, this message translates to:
  /// **'Name is invalid'**
  String get errorNameField;

  /// No description provided for @nextSignupStep.
  ///
  /// In en, this message translates to:
  /// **'Next: Complete some details'**
  String get nextSignupStep;

  /// No description provided for @errorCouldNotConnect.
  ///
  /// In en, this message translates to:
  /// **'Error: Couldn\'t connect'**
  String get errorCouldNotConnect;

  /// No description provided for @makeSureInternetConnection.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again'**
  String get makeSureInternetConnection;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @whatWeCallYouSignup.
  ///
  /// In en, this message translates to:
  /// **'What shall we call you?'**
  String get whatWeCallYouSignup;

  /// No description provided for @passwordStrength.
  ///
  /// In en, this message translates to:
  /// **'Password Strength'**
  String get passwordStrength;

  /// No description provided for @passwordRuleMinLength.
  ///
  /// In en, this message translates to:
  /// **'8+ characters'**
  String get passwordRuleMinLength;

  /// No description provided for @passwordRuleNumberOrSymbol.
  ///
  /// In en, this message translates to:
  /// **'Contains number or symbol'**
  String get passwordRuleNumberOrSymbol;

  /// No description provided for @passwordRuleUpperAndLower.
  ///
  /// In en, this message translates to:
  /// **'Upper & lower case'**
  String get passwordRuleUpperAndLower;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @applications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get applications;

  /// No description provided for @messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messages;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @completeYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Complete Your Profile'**
  String get completeYourProfile;

  /// No description provided for @basicInformation.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get basicInformation;

  /// No description provided for @preferencesSkills.
  ///
  /// In en, this message translates to:
  /// **'Preferences & Skills'**
  String get preferencesSkills;

  /// No description provided for @jobPreferencesSkills.
  ///
  /// In en, this message translates to:
  /// **'Job Preferences & Skills'**
  String get jobPreferencesSkills;

  /// No description provided for @jobPreferencesSkillsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'including the fields and skills you have mastered in each area.'**
  String get jobPreferencesSkillsSubtitle;

  /// No description provided for @selectSkills.
  ///
  /// In en, this message translates to:
  /// **'Select Skills'**
  String get selectSkills;

  /// No description provided for @jobTypesPreferred.
  ///
  /// In en, this message translates to:
  /// **'Job Types Preferred'**
  String get jobTypesPreferred;

  /// No description provided for @yourSkills.
  ///
  /// In en, this message translates to:
  /// **'Your Skills'**
  String get yourSkills;

  /// No description provided for @noSkillsSelectedPrompt.
  ///
  /// In en, this message translates to:
  /// **'No skills selected yet. Tap below to pick from available skills.'**
  String get noSkillsSelectedPrompt;

  /// No description provided for @requiredDocuments.
  ///
  /// In en, this message translates to:
  /// **'Required Documents'**
  String get requiredDocuments;

  /// No description provided for @uploadDocuments.
  ///
  /// In en, this message translates to:
  /// **'Upload Documents'**
  String get uploadDocuments;

  /// No description provided for @requiredDocumentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Please upload clear photos to verify your identity'**
  String get requiredDocumentsSubtitle;

  /// No description provided for @nationalIDCard.
  ///
  /// In en, this message translates to:
  /// **'National ID Card'**
  String get nationalIDCard;

  /// No description provided for @uploadID.
  ///
  /// In en, this message translates to:
  /// **'Upload ID Card'**
  String get uploadID;

  /// No description provided for @criminalRecord.
  ///
  /// In en, this message translates to:
  /// **'Criminal Record'**
  String get criminalRecord;

  /// No description provided for @uploadFile.
  ///
  /// In en, this message translates to:
  /// **'Upload File'**
  String get uploadFile;

  /// No description provided for @supportedFormats.
  ///
  /// In en, this message translates to:
  /// **'Supported formats: JPG, PNG, PDF (Max 5MB each)'**
  String get supportedFormats;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @selectYourLocation.
  ///
  /// In en, this message translates to:
  /// **'Select Your Location'**
  String get selectYourLocation;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @selectYourGender.
  ///
  /// In en, this message translates to:
  /// **'Select Your Gender'**
  String get selectYourGender;

  /// No description provided for @mainSkill.
  ///
  /// In en, this message translates to:
  /// **'Main Skill'**
  String get mainSkill;

  /// No description provided for @skill.
  ///
  /// In en, this message translates to:
  /// **'Skill {skillNum}'**
  String skill(Object skillNum);

  /// No description provided for @addAnotherSkill.
  ///
  /// In en, this message translates to:
  /// **'Add another skill'**
  String get addAnotherSkill;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get dateOfBirth;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @skipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skipForNow;

  /// No description provided for @networkConnectionError.
  ///
  /// In en, this message translates to:
  /// **'Network connection error'**
  String get networkConnectionError;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @applicationSent.
  ///
  /// In en, this message translates to:
  /// **'Application sent'**
  String get applicationSent;

  /// No description provided for @jobDetailsAndApply.
  ///
  /// In en, this message translates to:
  /// **'Job details & Apply'**
  String get jobDetailsAndApply;

  /// No description provided for @totalRequestedForPosition.
  ///
  /// In en, this message translates to:
  /// **'Total workers requested for this position'**
  String get totalRequestedForPosition;

  /// No description provided for @aboutTheJob.
  ///
  /// In en, this message translates to:
  /// **'About the job'**
  String get aboutTheJob;

  /// No description provided for @noAvailableDescriptionForJob.
  ///
  /// In en, this message translates to:
  /// **'No description provided for this job role.'**
  String get noAvailableDescriptionForJob;

  /// No description provided for @applyForPosition.
  ///
  /// In en, this message translates to:
  /// **'Apply for this position'**
  String get applyForPosition;

  /// No description provided for @sendApplication.
  ///
  /// In en, this message translates to:
  /// **'Send application'**
  String get sendApplication;

  /// No description provided for @youAreAllSet.
  ///
  /// In en, this message translates to:
  /// **'You\'re all set!'**
  String get youAreAllSet;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get backToHome;

  /// No description provided for @yourApplicationForJobRecorded.
  ///
  /// In en, this message translates to:
  /// **'Your application for {jobTitle} has been recorded.'**
  String yourApplicationForJobRecorded(String jobTitle);

  /// No description provided for @postJob.
  ///
  /// In en, this message translates to:
  /// **'Post Job'**
  String get postJob;

  /// No description provided for @postAJob.
  ///
  /// In en, this message translates to:
  /// **'Post a job'**
  String get postAJob;

  /// No description provided for @findYourNextGreatHire.
  ///
  /// In en, this message translates to:
  /// **'Find your next great hire'**
  String get findYourNextGreatHire;

  /// No description provided for @shareDetailsAndReachCandidates.
  ///
  /// In en, this message translates to:
  /// **'Share details and reach qualified candidates.'**
  String get shareDetailsAndReachCandidates;

  /// No description provided for @verificationRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Account Verification Required'**
  String get verificationRequiredTitle;

  /// No description provided for @verificationRequiredBannerMessage.
  ///
  /// In en, this message translates to:
  /// **'Account verification is required before publishing jobs. Upload your verification documents to get verified.'**
  String get verificationRequiredBannerMessage;

  /// No description provided for @verificationRequiredDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'Your business account must be verified to post jobs. Please upload your verification documents to continue.'**
  String get verificationRequiredDialogMessage;

  /// No description provided for @uploadDocumentsAction.
  ///
  /// In en, this message translates to:
  /// **'Upload Documents'**
  String get uploadDocumentsAction;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @basicInfoSection.
  ///
  /// In en, this message translates to:
  /// **'Basic Info'**
  String get basicInfoSection;

  /// No description provided for @jobTitle.
  ///
  /// In en, this message translates to:
  /// **'Job Title'**
  String get jobTitle;

  /// No description provided for @jobTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Product Designer'**
  String get jobTitleHint;

  /// No description provided for @jobTitleMinLengthError.
  ///
  /// In en, this message translates to:
  /// **'Job title must be at least 3 characters'**
  String get jobTitleMinLengthError;

  /// No description provided for @jobTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Job Type'**
  String get jobTypeLabel;

  /// No description provided for @jobTypePartTime.
  ///
  /// In en, this message translates to:
  /// **'Part Time'**
  String get jobTypePartTime;

  /// No description provided for @jobTypeTemp.
  ///
  /// In en, this message translates to:
  /// **'Temporary'**
  String get jobTypeTemp;

  /// No description provided for @jobTypeSide.
  ///
  /// In en, this message translates to:
  /// **'Side Gig'**
  String get jobTypeSide;

  /// No description provided for @jobTypeInformalFullTime.
  ///
  /// In en, this message translates to:
  /// **'Informal Full Time'**
  String get jobTypeInformalFullTime;

  /// No description provided for @jobDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get jobDescription;

  /// No description provided for @jobDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Describe the role, responsibilities, and requirements...'**
  String get jobDescriptionHint;

  /// No description provided for @jobDescriptionRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Description is required'**
  String get jobDescriptionRequiredError;

  /// No description provided for @locationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationLabel;

  /// No description provided for @locationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Cairo or Remote'**
  String get locationHint;

  /// No description provided for @locationRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Location is required'**
  String get locationRequiredError;

  /// No description provided for @requiredSkillsSection.
  ///
  /// In en, this message translates to:
  /// **'Required Skills'**
  String get requiredSkillsSection;

  /// No description provided for @skillsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load skills. Please try again.'**
  String get skillsLoadFailed;

  /// No description provided for @noSkillsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No skills available.'**
  String get noSkillsAvailable;

  /// No description provided for @selectAtLeastOneSkill.
  ///
  /// In en, this message translates to:
  /// **'Please select at least 1 skill'**
  String get selectAtLeastOneSkill;

  /// No description provided for @compensationAndPositionsSection.
  ///
  /// In en, this message translates to:
  /// **'Compensation & Positions'**
  String get compensationAndPositionsSection;

  /// No description provided for @payMinLabel.
  ///
  /// In en, this message translates to:
  /// **'Pay Min (EGP)'**
  String get payMinLabel;

  /// No description provided for @payMaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Pay Max (EGP)'**
  String get payMaxLabel;

  /// No description provided for @payMinHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 5000'**
  String get payMinHint;

  /// No description provided for @payMaxHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 8000'**
  String get payMaxHint;

  /// No description provided for @enterValidNumberError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get enterValidNumberError;

  /// No description provided for @payNonNegativeError.
  ///
  /// In en, this message translates to:
  /// **'Must be 0 or greater'**
  String get payNonNegativeError;

  /// No description provided for @payMaxLessThanMinError.
  ///
  /// In en, this message translates to:
  /// **'Must be ≥ Pay Min'**
  String get payMaxLessThanMinError;

  /// No description provided for @payPeriodLabel.
  ///
  /// In en, this message translates to:
  /// **'Pay Period'**
  String get payPeriodLabel;

  /// No description provided for @payPeriodHour.
  ///
  /// In en, this message translates to:
  /// **'Per Hour'**
  String get payPeriodHour;

  /// No description provided for @payPeriodDay.
  ///
  /// In en, this message translates to:
  /// **'Per Day'**
  String get payPeriodDay;

  /// No description provided for @payPeriodWeek.
  ///
  /// In en, this message translates to:
  /// **'Per Week'**
  String get payPeriodWeek;

  /// No description provided for @payPeriodMonth.
  ///
  /// In en, this message translates to:
  /// **'Per Month'**
  String get payPeriodMonth;

  /// No description provided for @payPeriodProject.
  ///
  /// In en, this message translates to:
  /// **'Per Project'**
  String get payPeriodProject;

  /// No description provided for @positionsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Positions Count'**
  String get positionsCountLabel;

  /// No description provided for @positionsCountMinError.
  ///
  /// In en, this message translates to:
  /// **'At least 1 position is required'**
  String get positionsCountMinError;

  /// No description provided for @scheduleSection.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get scheduleSection;

  /// No description provided for @startDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDateLabel;

  /// No description provided for @endDateLabel.
  ///
  /// In en, this message translates to:
  /// **'End Date (Optional)'**
  String get endDateLabel;

  /// No description provided for @selectDateHint.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get selectDateHint;

  /// No description provided for @clearEndDateTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear end date'**
  String get clearEndDateTooltip;

  /// No description provided for @endDateBeforeStartError.
  ///
  /// In en, this message translates to:
  /// **'End date must be on or after start date'**
  String get endDateBeforeStartError;

  /// No description provided for @jobPostedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Job posted successfully!'**
  String get jobPostedSuccess;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get hello;

  /// No description provided for @myPostedJobs.
  ///
  /// In en, this message translates to:
  /// **'My Posted Jobs'**
  String get myPostedJobs;

  /// No description provided for @exploreOpportunities.
  ///
  /// In en, this message translates to:
  /// **'Explore opportunities'**
  String get exploreOpportunities;

  /// No description provided for @publicJobsFeedComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Public Jobs Feed Coming Soon!'**
  String get publicJobsFeedComingSoon;

  /// No description provided for @weCurrentlyExpandingJobMarketplaceForJobSeekers.
  ///
  /// In en, this message translates to:
  /// **'We are currently expanding the job marketplace for job seekers.'**
  String get weCurrentlyExpandingJobMarketplaceForJobSeekers;

  /// No description provided for @noJobsPostedYet.
  ///
  /// In en, this message translates to:
  /// **'No jobs posted yet.'**
  String get noJobsPostedYet;

  /// No description provided for @currentlyAppliedCount.
  ///
  /// In en, this message translates to:
  /// **'{applicationsCount} Applied'**
  String currentlyAppliedCount(int applicationsCount);

  /// No description provided for @due.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get due;

  /// No description provided for @posted.
  ///
  /// In en, this message translates to:
  /// **'Posted'**
  String get posted;

  /// No description provided for @noAppliesYet.
  ///
  /// In en, this message translates to:
  /// **'No applies yet'**
  String get noAppliesYet;

  /// No description provided for @myApplications.
  ///
  /// In en, this message translates to:
  /// **'My Applications'**
  String get myApplications;

  /// No description provided for @postedJobsAndApplicants.
  ///
  /// In en, this message translates to:
  /// **'Posted Jobs & Applicants'**
  String get postedJobsAndApplicants;

  /// No description provided for @selectJobToViewApplicants.
  ///
  /// In en, this message translates to:
  /// **'Select a job to view and manage candidate applications.'**
  String get selectJobToViewApplicants;

  /// No description provided for @noApplicationsFound.
  ///
  /// In en, this message translates to:
  /// **'No Applications Found'**
  String get noApplicationsFound;

  /// No description provided for @noApplicationsFoundSub.
  ///
  /// In en, this message translates to:
  /// **'You have not submitted any applications for this filter.'**
  String get noApplicationsFoundSub;

  /// No description provided for @noApplicantsFound.
  ///
  /// In en, this message translates to:
  /// **'No Applicants Found'**
  String get noApplicantsFound;

  /// No description provided for @noApplicantsFoundSub.
  ///
  /// In en, this message translates to:
  /// **'No candidates match this filter for this job.'**
  String get noApplicantsFoundSub;

  /// No description provided for @withdrawApplication.
  ///
  /// In en, this message translates to:
  /// **'Withdraw Application'**
  String get withdrawApplication;

  /// No description provided for @withdrawApplicationConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw Application?'**
  String get withdrawApplicationConfirmTitle;

  /// No description provided for @withdrawApplicationConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to withdraw your application for this position? This action cannot be undone.'**
  String get withdrawApplicationConfirmMessage;

  /// No description provided for @withdrawSuccess.
  ///
  /// In en, this message translates to:
  /// **'Application withdrawn successfully'**
  String get withdrawSuccess;

  /// No description provided for @statusApplied.
  ///
  /// In en, this message translates to:
  /// **'Applied'**
  String get statusApplied;

  /// No description provided for @statusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get statusAccepted;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusRejected;

  /// No description provided for @statusWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get statusWithdrawn;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @acceptApplicantConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Accept Applicant?'**
  String get acceptApplicantConfirmTitle;

  /// No description provided for @acceptApplicantConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to accept this candidate for the position?'**
  String get acceptApplicantConfirmMessage;

  /// No description provided for @rejectApplicantConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject Applicant?'**
  String get rejectApplicantConfirmTitle;

  /// No description provided for @rejectApplicantConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reject this candidate application?'**
  String get rejectApplicantConfirmMessage;

  /// No description provided for @contactCandidate.
  ///
  /// In en, this message translates to:
  /// **'Contact Candidate (Email)'**
  String get contactCandidate;

  /// No description provided for @applicantProfile.
  ///
  /// In en, this message translates to:
  /// **'Applicant Profile'**
  String get applicantProfile;

  /// No description provided for @availabilitySchedule.
  ///
  /// In en, this message translates to:
  /// **'Availability Schedule'**
  String get availabilitySchedule;

  /// No description provided for @applicationTimeline.
  ///
  /// In en, this message translates to:
  /// **'Application Timeline'**
  String get applicationTimeline;

  /// No description provided for @allJobs.
  ///
  /// In en, this message translates to:
  /// **'All Jobs'**
  String get allJobs;

  /// No description provided for @myPostedJobsOnly.
  ///
  /// In en, this message translates to:
  /// **'My Posted Jobs'**
  String get myPostedJobsOnly;

  /// No description provided for @previousPage.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previousPage;

  /// No description provided for @nextPage.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextPage;

  /// No description provided for @pageInfo.
  ///
  /// In en, this message translates to:
  /// **'Page {currentPage} of {totalPages}'**
  String pageInfo(int currentPage, int totalPages);

  /// No description provided for @bio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bio;

  /// No description provided for @noBioAddedYet.
  ///
  /// In en, this message translates to:
  /// **'No bio added yet'**
  String get noBioAddedYet;

  /// No description provided for @editBio.
  ///
  /// In en, this message translates to:
  /// **'Edit Bio'**
  String get editBio;

  /// No description provided for @businessName.
  ///
  /// In en, this message translates to:
  /// **'Business Name'**
  String get businessName;

  /// No description provided for @businessNameLengthError.
  ///
  /// In en, this message translates to:
  /// **'Business name must be at least 2 characters'**
  String get businessNameLengthError;

  /// No description provided for @businessDetails.
  ///
  /// In en, this message translates to:
  /// **'Business Details'**
  String get businessDetails;

  /// No description provided for @industry.
  ///
  /// In en, this message translates to:
  /// **'Industry'**
  String get industry;

  /// No description provided for @appPreferences.
  ///
  /// In en, this message translates to:
  /// **'App Preferences'**
  String get appPreferences;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out of your account?'**
  String get logoutConfirmMessage;

  /// No description provided for @user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// No description provided for @businessOwner.
  ///
  /// In en, this message translates to:
  /// **'Business Owner'**
  String get businessOwner;

  /// No description provided for @jobSeeker.
  ///
  /// In en, this message translates to:
  /// **'Job Seeker'**
  String get jobSeeker;

  /// No description provided for @notSpecified.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get notSpecified;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @jobDetails.
  ///
  /// In en, this message translates to:
  /// **'Job Details'**
  String get jobDetails;

  /// No description provided for @viewApplicants.
  ///
  /// In en, this message translates to:
  /// **'View Applicants ({count})'**
  String viewApplicants(int count);

  /// No description provided for @chatPrototype.
  ///
  /// In en, this message translates to:
  /// **'Chat (Prototype)'**
  String get chatPrototype;

  /// No description provided for @homeServicePathTitle.
  ///
  /// In en, this message translates to:
  /// **'I Need a Home Service'**
  String get homeServicePathTitle;

  /// No description provided for @homeServicePathSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Post a home repair issue and choose the best technician to fix it.'**
  String get homeServicePathSubtitle;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account'**
  String get deleteAccountConfirmTitle;

  /// No description provided for @deleteAccountConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account?'**
  String get deleteAccountConfirmMessage;

  /// No description provided for @allPosts.
  ///
  /// In en, this message translates to:
  /// **'All Posts'**
  String get allPosts;

  /// No description provided for @homeServices.
  ///
  /// In en, this message translates to:
  /// **'Home Services'**
  String get homeServices;

  /// No description provided for @applyForRepair.
  ///
  /// In en, this message translates to:
  /// **'Apply for Service'**
  String get applyForRepair;

  /// No description provided for @repairDetails.
  ///
  /// In en, this message translates to:
  /// **'Service Details'**
  String get repairDetails;

  /// No description provided for @noRepairsPostedYet.
  ///
  /// In en, this message translates to:
  /// **'No home services or repairs found.'**
  String get noRepairsPostedYet;

  /// No description provided for @postedBy.
  ///
  /// In en, this message translates to:
  /// **'Posted by'**
  String get postedBy;

  /// No description provided for @myRepairs.
  ///
  /// In en, this message translates to:
  /// **'My Repairs'**
  String get myRepairs;

  /// No description provided for @myServices.
  ///
  /// In en, this message translates to:
  /// **'My Services'**
  String get myServices;

  /// No description provided for @postRepairRequest.
  ///
  /// In en, this message translates to:
  /// **'Post a Repair Request'**
  String get postRepairRequest;

  /// No description provided for @verificationRequiredRepair.
  ///
  /// In en, this message translates to:
  /// **'Verification required'**
  String get verificationRequiredRepair;

  /// No description provided for @verificationRequiredRepairMessage.
  ///
  /// In en, this message translates to:
  /// **'Verify your account before posting repair requests.'**
  String get verificationRequiredRepairMessage;

  /// No description provided for @uploadDocumentsActionRepair.
  ///
  /// In en, this message translates to:
  /// **'Upload documents'**
  String get uploadDocumentsActionRepair;

  /// No description provided for @repairTitleLengthError.
  ///
  /// In en, this message translates to:
  /// **'Title must be 3-120 characters'**
  String get repairTitleLengthError;

  /// No description provided for @selectRepairSkill.
  ///
  /// In en, this message translates to:
  /// **'Select one skill'**
  String get selectRepairSkill;

  /// No description provided for @repairSkillsHint.
  ///
  /// In en, this message translates to:
  /// **'Choose up to 10 skills to help match your request.'**
  String get repairSkillsHint;

  /// No description provided for @repairSkillSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search skills'**
  String get repairSkillSearchHint;

  /// No description provided for @repairSkillLimitReached.
  ///
  /// In en, this message translates to:
  /// **'You can add up to 10 skills.'**
  String get repairSkillLimitReached;

  /// No description provided for @addRepairSkill.
  ///
  /// In en, this message translates to:
  /// **'Add \"{skill}\"'**
  String addRepairSkill(String skill);

  /// No description provided for @repairSkillAdded.
  ///
  /// In en, this message translates to:
  /// **'Skill added'**
  String get repairSkillAdded;

  /// No description provided for @repairNoMatchingSkills.
  ///
  /// In en, this message translates to:
  /// **'No matching skills found.'**
  String get repairNoMatchingSkills;

  /// No description provided for @repairDescriptionError.
  ///
  /// In en, this message translates to:
  /// **'Description is required and must be 2000 characters or fewer'**
  String get repairDescriptionError;

  /// No description provided for @repairLocationRequired.
  ///
  /// In en, this message translates to:
  /// **'Location is required'**
  String get repairLocationRequired;

  /// No description provided for @repairBudgetNumberError.
  ///
  /// In en, this message translates to:
  /// **'Enter a number 0 or greater'**
  String get repairBudgetNumberError;

  /// No description provided for @repairBudgetRangeError.
  ///
  /// In en, this message translates to:
  /// **'Must be greater than or equal to min'**
  String get repairBudgetRangeError;

  /// No description provided for @repairContactPhoneHelper.
  ///
  /// In en, this message translates to:
  /// **'This stays hidden until a worker is accepted.'**
  String get repairContactPhoneHelper;

  /// No description provided for @repairPostedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Repair posted successfully'**
  String get repairPostedSuccess;

  /// No description provided for @repairUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Repair updated successfully'**
  String get repairUpdatedSuccess;

  /// No description provided for @noRepairRequestsYet.
  ///
  /// In en, this message translates to:
  /// **'No repair requests yet.'**
  String get noRepairRequestsYet;

  /// No description provided for @editRepairRequest.
  ///
  /// In en, this message translates to:
  /// **'Edit Repair Request'**
  String get editRepairRequest;

  /// No description provided for @cancelRepairRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel Request'**
  String get cancelRepairRequest;

  /// No description provided for @viewApplicantsCount.
  ///
  /// In en, this message translates to:
  /// **'View Applicants ({count})'**
  String viewApplicantsCount(Object count);

  /// No description provided for @comingNextPhase.
  ///
  /// In en, this message translates to:
  /// **'Coming in next phase'**
  String get comingNextPhase;

  /// No description provided for @homeRepairs.
  ///
  /// In en, this message translates to:
  /// **'Home Repairs'**
  String get homeRepairs;

  /// No description provided for @jobApplications.
  ///
  /// In en, this message translates to:
  /// **'Job Applications'**
  String get jobApplications;

  /// No description provided for @repairApplications.
  ///
  /// In en, this message translates to:
  /// **'Repair Applications'**
  String get repairApplications;

  /// No description provided for @applyForRepairAction.
  ///
  /// In en, this message translates to:
  /// **'Apply for Repair'**
  String get applyForRepairAction;

  /// No description provided for @alreadyAppliedRepair.
  ///
  /// In en, this message translates to:
  /// **'You have already applied to this repair request.'**
  String get alreadyAppliedRepair;

  /// No description provided for @withdrawRepairApplicationConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw Application?'**
  String get withdrawRepairApplicationConfirmTitle;

  /// No description provided for @withdrawRepairApplicationConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to withdraw your application for this repair request?'**
  String get withdrawRepairApplicationConfirmMessage;

  /// No description provided for @withdrawAcceptedServiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw from this service?'**
  String get withdrawAcceptedServiceTitle;

  /// No description provided for @withdrawAcceptedServiceMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to withdraw from this accepted service? The homeowner will be notified.'**
  String get withdrawAcceptedServiceMessage;

  /// No description provided for @phoneCopied.
  ///
  /// In en, this message translates to:
  /// **'Phone number copied to clipboard!'**
  String get phoneCopied;

  /// No description provided for @callHomeowner.
  ///
  /// In en, this message translates to:
  /// **'Call Homeowner'**
  String get callHomeowner;

  /// No description provided for @copyPhone.
  ///
  /// In en, this message translates to:
  /// **'Copy Phone Number'**
  String get copyPhone;

  /// No description provided for @contactInformation.
  ///
  /// In en, this message translates to:
  /// **'Contact Information'**
  String get contactInformation;

  /// No description provided for @newLabel.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newLabel;

  /// No description provided for @reviewsCount.
  ///
  /// In en, this message translates to:
  /// **'({count} reviews)'**
  String reviewsCount(Object count);

  /// No description provided for @noRepairApplicationsFound.
  ///
  /// In en, this message translates to:
  /// **'No repair applications found for this filter.'**
  String get noRepairApplicationsFound;

  /// No description provided for @filterRepairs.
  ///
  /// In en, this message translates to:
  /// **'Filter Repairs'**
  String get filterRepairs;

  /// No description provided for @minBudgetLabel.
  ///
  /// In en, this message translates to:
  /// **'Min Budget (EGP)'**
  String get minBudgetLabel;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear Filters'**
  String get clearFilters;

  /// No description provided for @applyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply Filters'**
  String get applyFilters;

  /// No description provided for @submitReview.
  ///
  /// In en, this message translates to:
  /// **'Submit Review'**
  String get submitReview;

  /// No description provided for @rateYourExperience.
  ///
  /// In en, this message translates to:
  /// **'Rate your experience (1 - 5 stars):'**
  String get rateYourExperience;

  /// No description provided for @writeCommentsFeedback.
  ///
  /// In en, this message translates to:
  /// **'Write your comments or feedback (optional)...'**
  String get writeCommentsFeedback;

  /// No description provided for @reviewSubmittedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Review submitted successfully!'**
  String get reviewSubmittedSuccess;

  /// No description provided for @reviewWorker.
  ///
  /// In en, this message translates to:
  /// **'Review Worker'**
  String get reviewWorker;

  /// No description provided for @reviewHomeowner.
  ///
  /// In en, this message translates to:
  /// **'Review Homeowner'**
  String get reviewHomeowner;

  /// No description provided for @userReviews.
  ///
  /// In en, this message translates to:
  /// **'User Reviews'**
  String get userReviews;

  /// No description provided for @reviewsTotal.
  ///
  /// In en, this message translates to:
  /// **'{count} Reviews Total'**
  String reviewsTotal(Object count);

  /// No description provided for @noReviewsYet.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get noReviewsYet;

  /// No description provided for @myRatingsReviews.
  ///
  /// In en, this message translates to:
  /// **'My Ratings & Reviews'**
  String get myRatingsReviews;

  /// No description provided for @viewPublicHomeownerReviews.
  ///
  /// In en, this message translates to:
  /// **'View your public homeowner reviews'**
  String get viewPublicHomeownerReviews;

  /// No description provided for @accountVerified.
  ///
  /// In en, this message translates to:
  /// **'Account Verified'**
  String get accountVerified;

  /// No description provided for @uploadVerificationDocuments.
  ///
  /// In en, this message translates to:
  /// **'Upload verification documents'**
  String get uploadVerificationDocuments;

  /// No description provided for @acceptApplicantConfirmContent.
  ///
  /// In en, this message translates to:
  /// **'Accepting this worker will assign the repair request to them and automatically reject other applicants.'**
  String get acceptApplicantConfirmContent;

  /// No description provided for @homeowner.
  ///
  /// In en, this message translates to:
  /// **'Homeowner'**
  String get homeowner;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @skills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get skills;

  /// No description provided for @copiedEmailToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied email ({email}) to clipboard'**
  String copiedEmailToClipboard(String email);

  /// No description provided for @noEmailAvailable.
  ///
  /// In en, this message translates to:
  /// **'No email address available'**
  String get noEmailAvailable;

  /// No description provided for @sunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get sunday;

  /// No description provided for @monday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get monday;

  /// No description provided for @tuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get tuesday;

  /// No description provided for @wednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get wednesday;

  /// No description provided for @thursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get friday;

  /// No description provided for @saturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get saturday;

  /// No description provided for @dayNumber.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String dayNumber(int day);

  /// No description provided for @jobApplicants.
  ///
  /// In en, this message translates to:
  /// **'Job Applicants'**
  String get jobApplicants;

  /// No description provided for @deleteJobConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Job?'**
  String get deleteJobConfirmTitle;

  /// No description provided for @deleteJobConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{jobTitle}\"? This action cannot be undone.'**
  String deleteJobConfirmMessage(String jobTitle);

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteJobTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete job'**
  String get deleteJobTooltip;

  /// No description provided for @jobDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Job deleted successfully'**
  String get jobDeletedSuccess;

  /// No description provided for @postJobEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Post a job to start receiving applicant submissions.'**
  String get postJobEmptySubtitle;

  /// No description provided for @jobStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get jobStatusOpen;

  /// No description provided for @jobStatusFilled.
  ///
  /// In en, this message translates to:
  /// **'Filled'**
  String get jobStatusFilled;

  /// No description provided for @jobStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get jobStatusClosed;

  /// No description provided for @applicantsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} Applicants'**
  String applicantsCountLabel(int count);

  /// No description provided for @viewApplicantsLabel.
  ///
  /// In en, this message translates to:
  /// **'View Applicants'**
  String get viewApplicantsLabel;

  /// No description provided for @applicationDetails.
  ///
  /// In en, this message translates to:
  /// **'Application Details'**
  String get applicationDetails;

  /// No description provided for @jobPosition.
  ///
  /// In en, this message translates to:
  /// **'Job Position'**
  String get jobPosition;

  /// No description provided for @submittedOnDate.
  ///
  /// In en, this message translates to:
  /// **'Submitted on {date}'**
  String submittedOnDate(String date);

  /// No description provided for @decisionLabel.
  ///
  /// In en, this message translates to:
  /// **'Decision: {status}'**
  String decisionLabel(String status);

  /// No description provided for @updatedOnDate.
  ///
  /// In en, this message translates to:
  /// **'Updated on {date}'**
  String updatedOnDate(String date);

  /// No description provided for @contactBusiness.
  ///
  /// In en, this message translates to:
  /// **'Contact Business'**
  String get contactBusiness;

  /// No description provided for @pickFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Pick from gallery'**
  String get pickFromGallery;

  /// No description provided for @captureWithCamera.
  ///
  /// In en, this message translates to:
  /// **'Capture with camera'**
  String get captureWithCamera;

  /// No description provided for @tryMockPhoto.
  ///
  /// In en, this message translates to:
  /// **'Try mock photo'**
  String get tryMockPhoto;

  /// No description provided for @sampleImageLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the sample image.'**
  String get sampleImageLoadError;

  /// No description provided for @photoPickerUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Photo picker is unavailable. Restart the app and try again.'**
  String get photoPickerUnavailable;

  /// No description provided for @photoPickerOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the photo picker.'**
  String get photoPickerOpenError;

  /// No description provided for @nationalIdFront.
  ///
  /// In en, this message translates to:
  /// **'National ID (Front)'**
  String get nationalIdFront;

  /// No description provided for @nationalIdBack.
  ///
  /// In en, this message translates to:
  /// **'National ID (Back)'**
  String get nationalIdBack;

  /// No description provided for @missingDocumentsError.
  ///
  /// In en, this message translates to:
  /// **'Please upload all required documents. Missing: {docs}.'**
  String missingDocumentsError(String docs);

  /// No description provided for @documentUploadedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Document uploaded successfully'**
  String get documentUploadedSuccess;

  /// No description provided for @documentAlreadyUploaded.
  ///
  /// In en, this message translates to:
  /// **'Document already uploaded.'**
  String get documentAlreadyUploaded;

  /// No description provided for @uploadIdFrontSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Upload front side of your ID'**
  String get uploadIdFrontSubtitle;

  /// No description provided for @uploadIdBackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Upload back side of your ID'**
  String get uploadIdBackSubtitle;

  /// No description provided for @uploadCriminalRecordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Upload a recent police clearance certificate'**
  String get uploadCriminalRecordSubtitle;

  /// No description provided for @photoSelected.
  ///
  /// In en, this message translates to:
  /// **'Photo selected'**
  String get photoSelected;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// No description provided for @businessNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Acme Tech Solutions'**
  String get businessNameHint;

  /// No description provided for @industryHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Technology, Retail, Hospitality'**
  String get industryHint;

  /// No description provided for @repairTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'What service you need?'**
  String get repairTitleLabel;

  /// No description provided for @repairDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get repairDescriptionLabel;

  /// No description provided for @skillRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Skill *'**
  String get skillRequiredLabel;

  /// No description provided for @budgetMinLabel.
  ///
  /// In en, this message translates to:
  /// **'Budget min (EGP)'**
  String get budgetMinLabel;

  /// No description provided for @budgetMaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Budget max (EGP)'**
  String get budgetMaxLabel;

  /// No description provided for @budgetLabel.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get budgetLabel;

  /// No description provided for @contactPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Contact phone'**
  String get contactPhoneLabel;

  /// No description provided for @markAsCompletedQuestion.
  ///
  /// In en, this message translates to:
  /// **'Mark as Completed?'**
  String get markAsCompletedQuestion;

  /// No description provided for @markAsCompletedMessage.
  ///
  /// In en, this message translates to:
  /// **'Confirming completion lets both you and the worker leave a review.'**
  String get markAsCompletedMessage;

  /// No description provided for @markAsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark as Completed'**
  String get markAsCompleted;

  /// No description provided for @repairMarkedCompletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Repair marked as completed!'**
  String get repairMarkedCompletedSuccess;

  /// No description provided for @repairCancelledSuccess.
  ///
  /// In en, this message translates to:
  /// **'Service request cancelled.'**
  String get repairCancelledSuccess;

  /// No description provided for @cancelRequestConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel request?'**
  String get cancelRequestConfirmTitle;

  /// No description provided for @cancelRequestConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'This request cannot be reopened.'**
  String get cancelRequestConfirmMessage;

  /// No description provided for @keepRequest.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get keepRequest;

  /// No description provided for @unableToLoadRepairs.
  ///
  /// In en, this message translates to:
  /// **'Unable to load repairs'**
  String get unableToLoadRepairs;

  /// No description provided for @applicationsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} applications'**
  String applicationsCount(int count);

  /// No description provided for @minBudgetHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 200'**
  String get minBudgetHint;

  /// No description provided for @reviewsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} Reviews'**
  String reviewsCountLabel(int count);

  /// No description provided for @viewReviews.
  ///
  /// In en, this message translates to:
  /// **'View Reviews'**
  String get viewReviews;

  /// No description provided for @repairStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get repairStatusOpen;

  /// No description provided for @repairStatusAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get repairStatusAssigned;

  /// No description provided for @repairStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get repairStatusCompleted;

  /// No description provided for @repairStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get repairStatusCancelled;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get version;

  /// No description provided for @introSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get introSkip;

  /// No description provided for @introNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get introNext;

  /// No description provided for @introGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get introGetStarted;

  /// No description provided for @introSlide1Title.
  ///
  /// In en, this message translates to:
  /// **'Welcome to WorkBridge'**
  String get introSlide1Title;

  /// No description provided for @introSlide1Subtitle.
  ///
  /// In en, this message translates to:
  /// **'The all-in-one platform connecting job seekers, business owners, and service requesters seamlessly.'**
  String get introSlide1Subtitle;

  /// No description provided for @introSlide2Title.
  ///
  /// In en, this message translates to:
  /// **'Discover Gigs & Jobs'**
  String get introSlide2Title;

  /// No description provided for @introSlide2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Find full-time careers or flexible freelance gigs that match your exact skills and location.'**
  String get introSlide2Subtitle;

  /// No description provided for @introSlide3Title.
  ///
  /// In en, this message translates to:
  /// **'Fast & Reliable Repairs'**
  String get introSlide3Title;

  /// No description provided for @introSlide3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Request trusted technicians for home or business repairs, or offer your services on demand.'**
  String get introSlide3Subtitle;

  /// No description provided for @badgeConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get badgeConnected;

  /// No description provided for @badgeExploreJobs.
  ///
  /// In en, this message translates to:
  /// **'Explore Jobs'**
  String get badgeExploreJobs;

  /// No description provided for @badgeVerifiedTechs.
  ///
  /// In en, this message translates to:
  /// **'Verified Techs'**
  String get badgeVerifiedTechs;

  /// No description provided for @badgeSecure.
  ///
  /// In en, this message translates to:
  /// **'Secure'**
  String get badgeSecure;

  /// No description provided for @badgeFastGigs.
  ///
  /// In en, this message translates to:
  /// **'Fast Gigs'**
  String get badgeFastGigs;

  /// No description provided for @badgeQualityRepair.
  ///
  /// In en, this message translates to:
  /// **'Quality Repair'**
  String get badgeQualityRepair;
}

class _SDelegate extends LocalizationsDelegate<S> {
  const _SDelegate();

  @override
  Future<S> load(Locale locale) {
    return SynchronousFuture<S>(lookupS(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_SDelegate old) => false;
}

S lookupS(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return SAr();
    case 'en':
      return SEn();
  }

  throw FlutterError(
    'S.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
