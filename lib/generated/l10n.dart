// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `WorkBridge`
  String get appName {
    return Intl.message('WorkBridge', name: 'appName', desc: '', args: []);
  }

  /// `WorkBridge Platform`
  String get appTitle {
    return Intl.message(
      'WorkBridge Platform',
      name: 'appTitle',
      desc: '',
      args: [],
    );
  }

  /// `Starting WorkBridge`
  String get splashLoadingState1 {
    return Intl.message(
      'Starting WorkBridge',
      name: 'splashLoadingState1',
      desc: '',
      args: [],
    );
  }

  /// `Loading app configuration`
  String get splashLoadingState2 {
    return Intl.message(
      'Loading app configuration',
      name: 'splashLoadingState2',
      desc: '',
      args: [],
    );
  }

  /// `Checking credentials`
  String get splashLoadingState3 {
    return Intl.message(
      'Checking credentials',
      name: 'splashLoadingState3',
      desc: '',
      args: [],
    );
  }

  /// `Ready`
  String get splashLoadingState4 {
    return Intl.message(
      'Ready',
      name: 'splashLoadingState4',
      desc: '',
      args: [],
    );
  }

  /// `Initializing...`
  String get splashLoadingStateDefault {
    return Intl.message(
      'Initializing...',
      name: 'splashLoadingStateDefault',
      desc: '',
      args: [],
    );
  }

  /// `Welcome back! Sign in to access your jobs, gigs, and services`
  String get loginSubtitle {
    return Intl.message(
      'Welcome back! Sign in to access your jobs, gigs, and services',
      name: 'loginSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Egypt (+20)`
  String get egyptPhoneCode {
    return Intl.message(
      'Egypt (+20)',
      name: 'egyptPhoneCode',
      desc: '',
      args: [],
    );
  }

  /// `Phone number or email`
  String get phoneOrEmailField {
    return Intl.message(
      'Phone number or email',
      name: 'phoneOrEmailField',
      desc: '',
      args: [],
    );
  }

  /// `01● ●●● ●●●● or email`
  String get phoneOrEmailFieldHint {
    return Intl.message(
      '01● ●●● ●●●● or email',
      name: 'phoneOrEmailFieldHint',
      desc: '',
      args: [],
    );
  }

  /// `email@exmaple.com`
  String get emailExample {
    return Intl.message(
      'email@exmaple.com',
      name: 'emailExample',
      desc: '',
      args: [],
    );
  }

  /// `your@email.com`
  String get yourEmail {
    return Intl.message(
      'your@email.com',
      name: 'yourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get emailAddress {
    return Intl.message(
      'Email Address',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Password`
  String get passwordField {
    return Intl.message('Password', name: 'passwordField', desc: '', args: []);
  }

  /// `Enter your password`
  String get enterYourPassword {
    return Intl.message(
      'Enter your password',
      name: 'enterYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm password`
  String get confirmPasswordField {
    return Intl.message(
      'Confirm password',
      name: 'confirmPasswordField',
      desc: '',
      args: [],
    );
  }

  /// `Create a secure password`
  String get createSecurePassword {
    return Intl.message(
      'Create a secure password',
      name: 'createSecurePassword',
      desc: '',
      args: [],
    );
  }

  /// `Re-enter your password`
  String get reEnterPassword {
    return Intl.message(
      'Re-enter your password',
      name: 'reEnterPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter a valid email`
  String get errorEmailField {
    return Intl.message(
      'Enter a valid email',
      name: 'errorEmailField',
      desc: '',
      args: [],
    );
  }

  /// `Password must be 8 length`
  String get errorConfirmPasswordField {
    return Intl.message(
      'Password must be 8 length',
      name: 'errorConfirmPasswordField',
      desc: '',
      args: [],
    );
  }

  /// `This field can't be empty`
  String get errorFieldIsEmpty {
    return Intl.message(
      'This field can\'t be empty',
      name: 'errorFieldIsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Remember me`
  String get rememberCheckbox {
    return Intl.message(
      'Remember me',
      name: 'rememberCheckbox',
      desc: '',
      args: [],
    );
  }

  /// `Forgot password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Log in`
  String get login {
    return Intl.message('Log in', name: 'login', desc: '', args: []);
  }

  /// `Sign up`
  String get signup {
    return Intl.message('Sign up', name: 'signup', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `OR CONTINUE WITH`
  String get continueLoginWithOptions {
    return Intl.message(
      'OR CONTINUE WITH',
      name: 'continueLoginWithOptions',
      desc: '',
      args: [],
    );
  }

  /// `OR SIGN UP WITH`
  String get continueSignupWithOptions {
    return Intl.message(
      'OR SIGN UP WITH',
      name: 'continueSignupWithOptions',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account?`
  String get haveNoLoginAccount {
    return Intl.message(
      'Don\'t have an account?',
      name: 'haveNoLoginAccount',
      desc: '',
      args: [],
    );
  }

  /// `Already Registered?`
  String get haveLoginAccount {
    return Intl.message(
      'Already Registered?',
      name: 'haveLoginAccount',
      desc: '',
      args: [],
    );
  }

  /// `By logging in, you agree to WorkBridge’s`
  String get loginScreenFooterTerms {
    return Intl.message(
      'By logging in, you agree to WorkBridge’s',
      name: 'loginScreenFooterTerms',
      desc: '',
      args: [],
    );
  }

  /// `By signing up, you agree to WorkBridge’s`
  String get signupScreenFooterTerms {
    return Intl.message(
      'By signing up, you agree to WorkBridge’s',
      name: 'signupScreenFooterTerms',
      desc: '',
      args: [],
    );
  }

  /// `Terms of Service`
  String get termsOfService {
    return Intl.message(
      'Terms of Service',
      name: 'termsOfService',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get privacyPolicy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Welcome back, {userName}!`
  String welcomeUser(String userName) {
    return Intl.message(
      'Welcome back, $userName!',
      name: 'welcomeUser',
      desc: '',
      args: [userName],
    );
  }

  /// `Jobs`
  String get jobs {
    return Intl.message('Jobs', name: 'jobs', desc: '', args: []);
  }

  /// `Search jobs, skills, or companies...`
  String get searchJobs {
    return Intl.message(
      'Search jobs, skills, or companies...',
      name: 'searchJobs',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `A server error occurred`
  String get serverError {
    return Intl.message(
      'A server error occurred',
      name: 'serverError',
      desc: '',
      args: [],
    );
  }

  /// `Please check your internet connection`
  String get networkError {
    return Intl.message(
      'Please check your internet connection',
      name: 'networkError',
      desc: '',
      args: [],
    );
  }

  /// `Change language`
  String get changeLanguage {
    return Intl.message(
      'Change language',
      name: 'changeLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Looks like you got lost!`
  String get notFoundRoute {
    return Intl.message(
      'Looks like you got lost!',
      name: 'notFoundRoute',
      desc: '',
      args: [],
    );
  }

  /// `Step {step} of {finalStep}`
  String step(int step, int finalStep) {
    return Intl.message(
      'Step $step of $finalStep',
      name: 'step',
      desc: '',
      args: [step, finalStep],
    );
  }

  /// `Account Credentials`
  String get step1 {
    return Intl.message(
      'Account Credentials',
      name: 'step1',
      desc: '',
      args: [],
    );
  }

  /// `Select Your Role`
  String get step2 {
    return Intl.message('Select Your Role', name: 'step2', desc: '', args: []);
  }

  /// `Personal Details`
  String get step3 {
    return Intl.message('Personal Details', name: 'step3', desc: '', args: []);
  }

  /// `Create Your Account`
  String get signupTitle1 {
    return Intl.message(
      'Create Your Account',
      name: 'signupTitle1',
      desc: '',
      args: [],
    );
  }

  /// `Enter your credentials to discover gigs and jobs across Egypt.`
  String get signupSubtitle1 {
    return Intl.message(
      'Enter your credentials to discover gigs and jobs across Egypt.',
      name: 'signupSubtitle1',
      desc: '',
      args: [],
    );
  }

  /// `How do you plan to use WorkBridge?`
  String get signupTitle2 {
    return Intl.message(
      'How do you plan to use WorkBridge?',
      name: 'signupTitle2',
      desc: '',
      args: [],
    );
  }

  /// `Select your primary role. You can interact with other features later.`
  String get signupSubtitle2 {
    return Intl.message(
      'Select your primary role. You can interact with other features later.',
      name: 'signupSubtitle2',
      desc: '',
      args: [],
    );
  }

  /// `Complete Your Profile`
  String get signupTitle3 {
    return Intl.message(
      'Complete Your Profile',
      name: 'signupTitle3',
      desc: '',
      args: [],
    );
  }

  /// `Tell us a bit about yourself to unlock matched gigs, full-time jobs, and shifts across Egypt.`
  String get signupSubtitle3 {
    return Intl.message(
      'Tell us a bit about yourself to unlock matched gigs, full-time jobs, and shifts across Egypt.',
      name: 'signupSubtitle3',
      desc: '',
      args: [],
    );
  }

  /// `Set Up Business Profile`
  String get signupTitle3BusinessProfile {
    return Intl.message(
      'Set Up Business Profile',
      name: 'signupTitle3BusinessProfile',
      desc: '',
      args: [],
    );
  }

  /// `Provide your company details to post jobs, discover Egyptian talent, and manage hiring across all governorates.`
  String get signupSubtitle3BusinessProfile {
    return Intl.message(
      'Provide your company details to post jobs, discover Egyptian talent, and manage hiring across all governorates.',
      name: 'signupSubtitle3BusinessProfile',
      desc: '',
      args: [],
    );
  }

  /// `Choose your path`
  String get choosePath {
    return Intl.message(
      'Choose your path',
      name: 'choosePath',
      desc: '',
      args: [],
    );
  }

  /// `I Want to Work`
  String get workPathTitle {
    return Intl.message(
      'I Want to Work',
      name: 'workPathTitle',
      desc: '',
      args: [],
    );
  }

  /// `If you are seeking a flexible job opportunities`
  String get workPathSubtitle {
    return Intl.message(
      'If you are seeking a flexible job opportunities',
      name: 'workPathSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `I Want to Hire`
  String get hirePathTitle {
    return Intl.message(
      'I Want to Hire',
      name: 'hirePathTitle',
      desc: '',
      args: [],
    );
  }

  /// `If you are a Business owner or a Contractor`
  String get hirePathSubtitle {
    return Intl.message(
      'If you are a Business owner or a Contractor',
      name: 'hirePathSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continueKeyword {
    return Intl.message(
      'Continue',
      name: 'continueKeyword',
      desc: '',
      args: [],
    );
  }

  /// `First name`
  String get firstName {
    return Intl.message('First name', name: 'firstName', desc: '', args: []);
  }

  /// `Your first name`
  String get yourFirstName {
    return Intl.message(
      'Your first name',
      name: 'yourFirstName',
      desc: '',
      args: [],
    );
  }

  /// `Last name`
  String get lastName {
    return Intl.message('Last name', name: 'lastName', desc: '', args: []);
  }

  /// `Your last name`
  String get yourLastName {
    return Intl.message(
      'Your last name',
      name: 'yourLastName',
      desc: '',
      args: [],
    );
  }

  /// `Name is invalid`
  String get errorNameField {
    return Intl.message(
      'Name is invalid',
      name: 'errorNameField',
      desc: '',
      args: [],
    );
  }

  /// `Next: Complete some details`
  String get nextSignupStep {
    return Intl.message(
      'Next: Complete some details',
      name: 'nextSignupStep',
      desc: '',
      args: [],
    );
  }

  /// `Error: Couldn't connect`
  String get errorCouldNotConnect {
    return Intl.message(
      'Error: Couldn\'t connect',
      name: 'errorCouldNotConnect',
      desc: '',
      args: [],
    );
  }

  /// `Check your internet connection and try again`
  String get makeSureInternetConnection {
    return Intl.message(
      'Check your internet connection and try again',
      name: 'makeSureInternetConnection',
      desc: '',
      args: [],
    );
  }

  /// `Error`
  String get error {
    return Intl.message('Error', name: 'error', desc: '', args: []);
  }

  /// `What shall we call you?`
  String get whatWeCallYouSignup {
    return Intl.message(
      'What shall we call you?',
      name: 'whatWeCallYouSignup',
      desc: '',
      args: [],
    );
  }

  /// `Password Strength`
  String get passwordStrength {
    return Intl.message(
      'Password Strength',
      name: 'passwordStrength',
      desc: '',
      args: [],
    );
  }

  /// `8+ characters`
  String get passwordRuleMinLength {
    return Intl.message(
      '8+ characters',
      name: 'passwordRuleMinLength',
      desc: '',
      args: [],
    );
  }

  /// `Contains number or symbol`
  String get passwordRuleNumberOrSymbol {
    return Intl.message(
      'Contains number or symbol',
      name: 'passwordRuleNumberOrSymbol',
      desc: '',
      args: [],
    );
  }

  /// `Upper & lower case`
  String get passwordRuleUpperAndLower {
    return Intl.message(
      'Upper & lower case',
      name: 'passwordRuleUpperAndLower',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Saved`
  String get saved {
    return Intl.message('Saved', name: 'saved', desc: '', args: []);
  }

  /// `Applications`
  String get applications {
    return Intl.message(
      'Applications',
      name: 'applications',
      desc: '',
      args: [],
    );
  }

  /// `Messages`
  String get messages {
    return Intl.message('Messages', name: 'messages', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Complete Your Profile`
  String get completeYourProfile {
    return Intl.message(
      'Complete Your Profile',
      name: 'completeYourProfile',
      desc: '',
      args: [],
    );
  }

  /// `Basic Information`
  String get basicInformation {
    return Intl.message(
      'Basic Information',
      name: 'basicInformation',
      desc: '',
      args: [],
    );
  }

  /// `Preferences & Skills`
  String get PreferencesSkills {
    return Intl.message(
      'Preferences & Skills',
      name: 'PreferencesSkills',
      desc: '',
      args: [],
    );
  }

  /// `Job Preferences & Skills`
  String get jobPreferencesSkills {
    return Intl.message(
      'Job Preferences & Skills',
      name: 'jobPreferencesSkills',
      desc: '',
      args: [],
    );
  }

  /// `including the fields and skills you have mastered in each area.`
  String get jobPreferencesSkillsSubtitle {
    return Intl.message(
      'including the fields and skills you have mastered in each area.',
      name: 'jobPreferencesSkillsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Required Documents`
  String get requiredDocuments {
    return Intl.message(
      'Required Documents',
      name: 'requiredDocuments',
      desc: '',
      args: [],
    );
  }

  /// `Upload Documents`
  String get uploadDocuments {
    return Intl.message(
      'Upload Documents',
      name: 'uploadDocuments',
      desc: '',
      args: [],
    );
  }

  /// `Please upload clear photos to verify your identity`
  String get requiredDocumentsSubtitle {
    return Intl.message(
      'Please upload clear photos to verify your identity',
      name: 'requiredDocumentsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `National ID Card`
  String get nationalIDCard {
    return Intl.message(
      'National ID Card',
      name: 'nationalIDCard',
      desc: '',
      args: [],
    );
  }

  /// `Upload ID Card`
  String get uploadID {
    return Intl.message('Upload ID Card', name: 'uploadID', desc: '', args: []);
  }

  /// `Criminal Record`
  String get criminalRecord {
    return Intl.message(
      'Criminal Record',
      name: 'criminalRecord',
      desc: '',
      args: [],
    );
  }

  /// `Upload File`
  String get uploadFile {
    return Intl.message('Upload File', name: 'uploadFile', desc: '', args: []);
  }

  /// `Supported formats: JPG, PNG, PDF (Max 5MB each)`
  String get supportedFormats {
    return Intl.message(
      'Supported formats: JPG, PNG, PDF (Max 5MB each)',
      name: 'supportedFormats',
      desc: '',
      args: [],
    );
  }

  /// `City`
  String get city {
    return Intl.message('City', name: 'city', desc: '', args: []);
  }

  /// `Select Your Location`
  String get selectYourLocation {
    return Intl.message(
      'Select Your Location',
      name: 'selectYourLocation',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Gender`
  String get gender {
    return Intl.message('Gender', name: 'gender', desc: '', args: []);
  }

  /// `Select Your Gender`
  String get selectYourGender {
    return Intl.message(
      'Select Your Gender',
      name: 'selectYourGender',
      desc: '',
      args: [],
    );
  }

  /// `Main Skill`
  String get mainSkill {
    return Intl.message('Main Skill', name: 'mainSkill', desc: '', args: []);
  }

  /// `Skill {skillNum}`
  String skill(Object skillNum) {
    return Intl.message(
      'Skill $skillNum',
      name: 'skill',
      desc: '',
      args: [skillNum],
    );
  }

  /// `Add another skill`
  String get addAnotherSkill {
    return Intl.message(
      'Add another skill',
      name: 'addAnotherSkill',
      desc: '',
      args: [],
    );
  }

  /// `Date of Birth`
  String get dateOfBirth {
    return Intl.message(
      'Date of Birth',
      name: 'dateOfBirth',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
  }

  /// `Skip for now`
  String get skipForNow {
    return Intl.message('Skip for now', name: 'skipForNow', desc: '', args: []);
  }

  /// `Network connection error`
  String get networkConnectionError {
    return Intl.message(
      'Network connection error',
      name: 'networkConnectionError',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong`
  String get somethingWentWrong {
    return Intl.message(
      'Something went wrong',
      name: 'somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `Application sent`
  String get applicationSent {
    return Intl.message(
      'Application sent',
      name: 'applicationSent',
      desc: '',
      args: [],
    );
  }

  /// `Job details & Apply`
  String get jobDetailsAndApply {
    return Intl.message(
      'Job details & Apply',
      name: 'jobDetailsAndApply',
      desc: '',
      args: [],
    );
  }

  /// `About the job`
  String get aboutTheJob {
    return Intl.message(
      'About the job',
      name: 'aboutTheJob',
      desc: '',
      args: [],
    );
  }

  /// `No description provided for this job role.`
  String get noAvailableDescriptionForJob {
    return Intl.message(
      'No description provided for this job role.',
      name: 'noAvailableDescriptionForJob',
      desc: '',
      args: [],
    );
  }

  /// `Apply for this position`
  String get applyForPosition {
    return Intl.message(
      'Apply for this position',
      name: 'applyForPosition',
      desc: '',
      args: [],
    );
  }

  /// `Send application`
  String get sendApplication {
    return Intl.message(
      'Send application',
      name: 'sendApplication',
      desc: '',
      args: [],
    );
  }

  /// `You're all set!`
  String get youAreAllSet {
    return Intl.message(
      'You\'re all set!',
      name: 'youAreAllSet',
      desc: '',
      args: [],
    );
  }

  /// `Back to home`
  String get backToHome {
    return Intl.message('Back to home', name: 'backToHome', desc: '', args: []);
  }

  /// `Your application for {jobTitle} has been recorded.`
  String yourApplicationForJobRecorded(String jobTitle) {
    return Intl.message(
      'Your application for $jobTitle has been recorded.',
      name: 'yourApplicationForJobRecorded',
      desc: '',
      args: [jobTitle],
    );
  }

  /// `Post Job`
  String get postJob {
    return Intl.message('Post Job', name: 'postJob', desc: '', args: []);
  }

  /// `Post a job`
  String get postAJob {
    return Intl.message('Post a job', name: 'postAJob', desc: '', args: []);
  }

  /// `Find your next great hire`
  String get findYourNextGreatHire {
    return Intl.message(
      'Find your next great hire',
      name: 'findYourNextGreatHire',
      desc: '',
      args: [],
    );
  }

  /// `Share details and reach qualified candidates.`
  String get shareDetailsAndReachCandidates {
    return Intl.message(
      'Share details and reach qualified candidates.',
      name: 'shareDetailsAndReachCandidates',
      desc: '',
      args: [],
    );
  }

  /// `Account Verification Required`
  String get verificationRequiredTitle {
    return Intl.message(
      'Account Verification Required',
      name: 'verificationRequiredTitle',
      desc: '',
      args: [],
    );
  }

  /// `Account verification is required before publishing jobs. Upload your verification documents to get verified.`
  String get verificationRequiredBannerMessage {
    return Intl.message(
      'Account verification is required before publishing jobs. Upload your verification documents to get verified.',
      name: 'verificationRequiredBannerMessage',
      desc: '',
      args: [],
    );
  }

  /// `Your business account must be verified to post jobs. Please upload your verification documents to continue.`
  String get verificationRequiredDialogMessage {
    return Intl.message(
      'Your business account must be verified to post jobs. Please upload your verification documents to continue.',
      name: 'verificationRequiredDialogMessage',
      desc: '',
      args: [],
    );
  }

  /// `Upload Documents`
  String get uploadDocumentsAction {
    return Intl.message(
      'Upload Documents',
      name: 'uploadDocumentsAction',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Basic Info`
  String get basicInfoSection {
    return Intl.message(
      'Basic Info',
      name: 'basicInfoSection',
      desc: '',
      args: [],
    );
  }

  /// `Job Title`
  String get jobTitle {
    return Intl.message('Job Title', name: 'jobTitle', desc: '', args: []);
  }

  /// `e.g. Product Designer`
  String get jobTitleHint {
    return Intl.message(
      'e.g. Product Designer',
      name: 'jobTitleHint',
      desc: '',
      args: [],
    );
  }

  /// `Job title must be at least 3 characters`
  String get jobTitleMinLengthError {
    return Intl.message(
      'Job title must be at least 3 characters',
      name: 'jobTitleMinLengthError',
      desc: '',
      args: [],
    );
  }

  /// `Job Type`
  String get jobTypeLabel {
    return Intl.message('Job Type', name: 'jobTypeLabel', desc: '', args: []);
  }

  /// `Part Time`
  String get jobTypePartTime {
    return Intl.message(
      'Part Time',
      name: 'jobTypePartTime',
      desc: '',
      args: [],
    );
  }

  /// `Temporary`
  String get jobTypeTemp {
    return Intl.message('Temporary', name: 'jobTypeTemp', desc: '', args: []);
  }

  /// `Side Gig`
  String get jobTypeSide {
    return Intl.message('Side Gig', name: 'jobTypeSide', desc: '', args: []);
  }

  /// `Informal Full Time`
  String get jobTypeInformalFullTime {
    return Intl.message(
      'Informal Full Time',
      name: 'jobTypeInformalFullTime',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get jobDescription {
    return Intl.message(
      'Description',
      name: 'jobDescription',
      desc: '',
      args: [],
    );
  }

  /// `Describe the role, responsibilities, and requirements...`
  String get jobDescriptionHint {
    return Intl.message(
      'Describe the role, responsibilities, and requirements...',
      name: 'jobDescriptionHint',
      desc: '',
      args: [],
    );
  }

  /// `Description is required`
  String get jobDescriptionRequiredError {
    return Intl.message(
      'Description is required',
      name: 'jobDescriptionRequiredError',
      desc: '',
      args: [],
    );
  }

  /// `Location`
  String get locationLabel {
    return Intl.message('Location', name: 'locationLabel', desc: '', args: []);
  }

  /// `e.g. Cairo or Remote`
  String get locationHint {
    return Intl.message(
      'e.g. Cairo or Remote',
      name: 'locationHint',
      desc: '',
      args: [],
    );
  }

  /// `Location is required`
  String get locationRequiredError {
    return Intl.message(
      'Location is required',
      name: 'locationRequiredError',
      desc: '',
      args: [],
    );
  }

  /// `Required Skills`
  String get requiredSkillsSection {
    return Intl.message(
      'Required Skills',
      name: 'requiredSkillsSection',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load skills. Please try again.`
  String get skillsLoadFailed {
    return Intl.message(
      'Failed to load skills. Please try again.',
      name: 'skillsLoadFailed',
      desc: '',
      args: [],
    );
  }

  /// `No skills available.`
  String get noSkillsAvailable {
    return Intl.message(
      'No skills available.',
      name: 'noSkillsAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Please select at least 1 skill`
  String get selectAtLeastOneSkill {
    return Intl.message(
      'Please select at least 1 skill',
      name: 'selectAtLeastOneSkill',
      desc: '',
      args: [],
    );
  }

  /// `Compensation & Positions`
  String get compensationAndPositionsSection {
    return Intl.message(
      'Compensation & Positions',
      name: 'compensationAndPositionsSection',
      desc: '',
      args: [],
    );
  }

  /// `Pay Min (EGP)`
  String get payMinLabel {
    return Intl.message(
      'Pay Min (EGP)',
      name: 'payMinLabel',
      desc: '',
      args: [],
    );
  }

  /// `Pay Max (EGP)`
  String get payMaxLabel {
    return Intl.message(
      'Pay Max (EGP)',
      name: 'payMaxLabel',
      desc: '',
      args: [],
    );
  }

  /// `e.g. 5000`
  String get payMinHint {
    return Intl.message('e.g. 5000', name: 'payMinHint', desc: '', args: []);
  }

  /// `e.g. 8000`
  String get payMaxHint {
    return Intl.message('e.g. 8000', name: 'payMaxHint', desc: '', args: []);
  }

  /// `Enter a valid number`
  String get enterValidNumberError {
    return Intl.message(
      'Enter a valid number',
      name: 'enterValidNumberError',
      desc: '',
      args: [],
    );
  }

  /// `Must be 0 or greater`
  String get payNonNegativeError {
    return Intl.message(
      'Must be 0 or greater',
      name: 'payNonNegativeError',
      desc: '',
      args: [],
    );
  }

  /// `Must be ≥ Pay Min`
  String get payMaxLessThanMinError {
    return Intl.message(
      'Must be ≥ Pay Min',
      name: 'payMaxLessThanMinError',
      desc: '',
      args: [],
    );
  }

  /// `Pay Period`
  String get payPeriodLabel {
    return Intl.message(
      'Pay Period',
      name: 'payPeriodLabel',
      desc: '',
      args: [],
    );
  }

  /// `Per Hour`
  String get payPeriodHour {
    return Intl.message('Per Hour', name: 'payPeriodHour', desc: '', args: []);
  }

  /// `Per Day`
  String get payPeriodDay {
    return Intl.message('Per Day', name: 'payPeriodDay', desc: '', args: []);
  }

  /// `Per Week`
  String get payPeriodWeek {
    return Intl.message('Per Week', name: 'payPeriodWeek', desc: '', args: []);
  }

  /// `Per Month`
  String get payPeriodMonth {
    return Intl.message(
      'Per Month',
      name: 'payPeriodMonth',
      desc: '',
      args: [],
    );
  }

  /// `Per Project`
  String get payPeriodProject {
    return Intl.message(
      'Per Project',
      name: 'payPeriodProject',
      desc: '',
      args: [],
    );
  }

  /// `Positions Count`
  String get positionsCountLabel {
    return Intl.message(
      'Positions Count',
      name: 'positionsCountLabel',
      desc: '',
      args: [],
    );
  }

  /// `At least 1 position is required`
  String get positionsCountMinError {
    return Intl.message(
      'At least 1 position is required',
      name: 'positionsCountMinError',
      desc: '',
      args: [],
    );
  }

  /// `Schedule`
  String get scheduleSection {
    return Intl.message(
      'Schedule',
      name: 'scheduleSection',
      desc: '',
      args: [],
    );
  }

  /// `Start Date`
  String get startDateLabel {
    return Intl.message(
      'Start Date',
      name: 'startDateLabel',
      desc: '',
      args: [],
    );
  }

  /// `End Date (Optional)`
  String get endDateLabel {
    return Intl.message(
      'End Date (Optional)',
      name: 'endDateLabel',
      desc: '',
      args: [],
    );
  }

  /// `Select date`
  String get selectDateHint {
    return Intl.message(
      'Select date',
      name: 'selectDateHint',
      desc: '',
      args: [],
    );
  }

  /// `Clear end date`
  String get clearEndDateTooltip {
    return Intl.message(
      'Clear end date',
      name: 'clearEndDateTooltip',
      desc: '',
      args: [],
    );
  }

  /// `End date must be on or after start date`
  String get endDateBeforeStartError {
    return Intl.message(
      'End date must be on or after start date',
      name: 'endDateBeforeStartError',
      desc: '',
      args: [],
    );
  }

  /// `Job posted successfully!`
  String get jobPostedSuccess {
    return Intl.message(
      'Job posted successfully!',
      name: 'jobPostedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Hello`
  String get hello {
    return Intl.message('Hello', name: 'hello', desc: '', args: []);
  }

  /// `My Posted Jobs`
  String get myPostedJobs {
    return Intl.message(
      'My Posted Jobs',
      name: 'myPostedJobs',
      desc: '',
      args: [],
    );
  }

  /// `Explore opportunities`
  String get exploreOpportunities {
    return Intl.message(
      'Explore opportunities',
      name: 'exploreOpportunities',
      desc: '',
      args: [],
    );
  }

  /// `Public Jobs Feed Coming Soon!`
  String get publicJobsFeedComingSoon {
    return Intl.message(
      'Public Jobs Feed Coming Soon!',
      name: 'publicJobsFeedComingSoon',
      desc: '',
      args: [],
    );
  }

  /// `We are currently expanding the job marketplace for job seekers.`
  String get weCurrentlyExpandingJobMarketplaceForJobSeekers {
    return Intl.message(
      'We are currently expanding the job marketplace for job seekers.',
      name: 'weCurrentlyExpandingJobMarketplaceForJobSeekers',
      desc: '',
      args: [],
    );
  }

  /// `No jobs posted yet.`
  String get noJobsPostedYet {
    return Intl.message(
      'No jobs posted yet.',
      name: 'noJobsPostedYet',
      desc: '',
      args: [],
    );
  }

  /// `{applicationsCount} Applied`
  String currentlyAppliedCount(int applicationsCount) {
    return Intl.message(
      '$applicationsCount Applied',
      name: 'currentlyAppliedCount',
      desc: '',
      args: [applicationsCount],
    );
  }

  /// `Due`
  String get due {
    return Intl.message('Due', name: 'due', desc: '', args: []);
  }

  /// `Posted`
  String get posted {
    return Intl.message('Posted', name: 'posted', desc: '', args: []);
  }

  /// `No applies yet`
  String get noAppliesYet {
    return Intl.message(
      'No applies yet',
      name: 'noAppliesYet',
      desc: '',
      args: [],
    );
  }

  /// `My Applications`
  String get myApplications {
    return Intl.message(
      'My Applications',
      name: 'myApplications',
      desc: '',
      args: [],
    );
  }

  /// `Posted Jobs & Applicants`
  String get postedJobsAndApplicants {
    return Intl.message(
      'Posted Jobs & Applicants',
      name: 'postedJobsAndApplicants',
      desc: '',
      args: [],
    );
  }

  /// `Select a job to view and manage candidate applications.`
  String get selectJobToViewApplicants {
    return Intl.message(
      'Select a job to view and manage candidate applications.',
      name: 'selectJobToViewApplicants',
      desc: '',
      args: [],
    );
  }

  /// `No Applications Found`
  String get noApplicationsFound {
    return Intl.message(
      'No Applications Found',
      name: 'noApplicationsFound',
      desc: '',
      args: [],
    );
  }

  /// `You have not submitted any applications for this filter.`
  String get noApplicationsFoundSub {
    return Intl.message(
      'You have not submitted any applications for this filter.',
      name: 'noApplicationsFoundSub',
      desc: '',
      args: [],
    );
  }

  /// `No Applicants Found`
  String get noApplicantsFound {
    return Intl.message(
      'No Applicants Found',
      name: 'noApplicantsFound',
      desc: '',
      args: [],
    );
  }

  /// `No candidates match this filter for this job.`
  String get noApplicantsFoundSub {
    return Intl.message(
      'No candidates match this filter for this job.',
      name: 'noApplicantsFoundSub',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw Application`
  String get withdrawApplication {
    return Intl.message(
      'Withdraw Application',
      name: 'withdrawApplication',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw Application?`
  String get withdrawApplicationConfirmTitle {
    return Intl.message(
      'Withdraw Application?',
      name: 'withdrawApplicationConfirmTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to withdraw your application for this position? This action cannot be undone.`
  String get withdrawApplicationConfirmMessage {
    return Intl.message(
      'Are you sure you want to withdraw your application for this position? This action cannot be undone.',
      name: 'withdrawApplicationConfirmMessage',
      desc: '',
      args: [],
    );
  }

  /// `Application withdrawn successfully`
  String get withdrawSuccess {
    return Intl.message(
      'Application withdrawn successfully',
      name: 'withdrawSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Applied`
  String get statusApplied {
    return Intl.message('Applied', name: 'statusApplied', desc: '', args: []);
  }

  /// `Accepted`
  String get statusAccepted {
    return Intl.message('Accepted', name: 'statusAccepted', desc: '', args: []);
  }

  /// `Rejected`
  String get statusRejected {
    return Intl.message('Rejected', name: 'statusRejected', desc: '', args: []);
  }

  /// `Withdrawn`
  String get statusWithdrawn {
    return Intl.message(
      'Withdrawn',
      name: 'statusWithdrawn',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get statusCompleted {
    return Intl.message(
      'Completed',
      name: 'statusCompleted',
      desc: '',
      args: [],
    );
  }

  /// `Accept`
  String get accept {
    return Intl.message('Accept', name: 'accept', desc: '', args: []);
  }

  /// `Reject`
  String get reject {
    return Intl.message('Reject', name: 'reject', desc: '', args: []);
  }

  /// `Accept Applicant?`
  String get acceptApplicantConfirmTitle {
    return Intl.message(
      'Accept Applicant?',
      name: 'acceptApplicantConfirmTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to accept this candidate for the position?`
  String get acceptApplicantConfirmMessage {
    return Intl.message(
      'Are you sure you want to accept this candidate for the position?',
      name: 'acceptApplicantConfirmMessage',
      desc: '',
      args: [],
    );
  }

  /// `Reject Applicant?`
  String get rejectApplicantConfirmTitle {
    return Intl.message(
      'Reject Applicant?',
      name: 'rejectApplicantConfirmTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to reject this candidate application?`
  String get rejectApplicantConfirmMessage {
    return Intl.message(
      'Are you sure you want to reject this candidate application?',
      name: 'rejectApplicantConfirmMessage',
      desc: '',
      args: [],
    );
  }

  /// `Contact Candidate (Email)`
  String get contactCandidate {
    return Intl.message(
      'Contact Candidate (Email)',
      name: 'contactCandidate',
      desc: '',
      args: [],
    );
  }

  /// `Applicant Profile`
  String get applicantProfile {
    return Intl.message(
      'Applicant Profile',
      name: 'applicantProfile',
      desc: '',
      args: [],
    );
  }

  /// `Availability Schedule`
  String get availabilitySchedule {
    return Intl.message(
      'Availability Schedule',
      name: 'availabilitySchedule',
      desc: '',
      args: [],
    );
  }

  /// `Application Timeline`
  String get applicationTimeline {
    return Intl.message(
      'Application Timeline',
      name: 'applicationTimeline',
      desc: '',
      args: [],
    );
  }

  /// `All Jobs`
  String get allJobs {
    return Intl.message('All Jobs', name: 'allJobs', desc: '', args: []);
  }

  /// `My Posted Jobs`
  String get myPostedJobsOnly {
    return Intl.message(
      'My Posted Jobs',
      name: 'myPostedJobsOnly',
      desc: '',
      args: [],
    );
  }

  /// `Previous`
  String get previousPage {
    return Intl.message('Previous', name: 'previousPage', desc: '', args: []);
  }

  /// `Next`
  String get nextPage {
    return Intl.message('Next', name: 'nextPage', desc: '', args: []);
  }

  /// `Page {currentPage} of {totalPages}`
  String pageInfo(int currentPage, int totalPages) {
    return Intl.message(
      'Page $currentPage of $totalPages',
      name: 'pageInfo',
      desc: '',
      args: [currentPage, totalPages],
    );
  }

  /// `Bio`
  String get bio {
    return Intl.message('Bio', name: 'bio', desc: '', args: []);
  }

  /// `No bio added yet`
  String get noBioAddedYet {
    return Intl.message(
      'No bio added yet',
      name: 'noBioAddedYet',
      desc: '',
      args: [],
    );
  }

  /// `Edit Bio`
  String get editBio {
    return Intl.message('Edit Bio', name: 'editBio', desc: '', args: []);
  }

  /// `Business Name`
  String get businessName {
    return Intl.message(
      'Business Name',
      name: 'businessName',
      desc: '',
      args: [],
    );
  }

  /// `Industry`
  String get industry {
    return Intl.message('Industry', name: 'industry', desc: '', args: []);
  }

  /// `App Preferences`
  String get appPreferences {
    return Intl.message(
      'App Preferences',
      name: 'appPreferences',
      desc: '',
      args: [],
    );
  }

  /// `Dark Mode`
  String get darkMode {
    return Intl.message('Dark Mode', name: 'darkMode', desc: '', args: []);
  }

  /// `Arabic`
  String get arabic {
    return Intl.message('Arabic', name: 'arabic', desc: '', args: []);
  }

  /// `English`
  String get english {
    return Intl.message('English', name: 'english', desc: '', args: []);
  }

  /// `Log out`
  String get logout {
    return Intl.message('Log out', name: 'logout', desc: '', args: []);
  }

  /// `Log out?`
  String get logoutConfirmTitle {
    return Intl.message(
      'Log out?',
      name: 'logoutConfirmTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to log out of your account?`
  String get logoutConfirmMessage {
    return Intl.message(
      'Are you sure you want to log out of your account?',
      name: 'logoutConfirmMessage',
      desc: '',
      args: [],
    );
  }

  /// `User`
  String get user {
    return Intl.message('User', name: 'user', desc: '', args: []);
  }

  /// `Business Owner`
  String get businessOwner {
    return Intl.message(
      'Business Owner',
      name: 'businessOwner',
      desc: '',
      args: [],
    );
  }

  /// `Job Seeker`
  String get jobSeeker {
    return Intl.message('Job Seeker', name: 'jobSeeker', desc: '', args: []);
  }

  /// `Not specified`
  String get notSpecified {
    return Intl.message(
      'Not specified',
      name: 'notSpecified',
      desc: '',
      args: [],
    );
  }

  /// `Theme`
  String get theme {
    return Intl.message('Theme', name: 'theme', desc: '', args: []);
  }

  /// `Light`
  String get light {
    return Intl.message('Light', name: 'light', desc: '', args: []);
  }

  /// `Dark`
  String get dark {
    return Intl.message('Dark', name: 'dark', desc: '', args: []);
  }

  /// `System`
  String get system {
    return Intl.message('System', name: 'system', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Job Details`
  String get jobDetails {
    return Intl.message('Job Details', name: 'jobDetails', desc: '', args: []);
  }

  /// `View Applicants ({count})`
  String viewApplicants(int count) {
    return Intl.message(
      'View Applicants ($count)',
      name: 'viewApplicants',
      desc: '',
      args: [count],
    );
  }

  /// `Chat (Prototype)`
  String get chatPrototype {
    return Intl.message(
      'Chat (Prototype)',
      name: 'chatPrototype',
      desc: '',
      args: [],
    );
  }

  /// `I Need a Home Service`
  String get homeServicePathTitle {
    return Intl.message(
      'I Need a Home Service',
      name: 'homeServicePathTitle',
      desc: '',
      args: [],
    );
  }

  /// `Post a home repair issue and choose the best technician to fix it.`
  String get homeServicePathSubtitle {
    return Intl.message(
      'Post a home repair issue and choose the best technician to fix it.',
      name: 'homeServicePathSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Delete account`
  String get deleteAccount {
    return Intl.message(
      'Delete account',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Delete your account`
  String get deleteAccountConfirmTitle {
    return Intl.message(
      'Delete your account',
      name: 'deleteAccountConfirmTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete your account?`
  String get deleteAccountConfirmMessage {
    return Intl.message(
      'Are you sure you want to delete your account?',
      name: 'deleteAccountConfirmMessage',
      desc: '',
      args: [],
    );
  }

  /// `All Posts`
  String get allPosts {
    return Intl.message('All Posts', name: 'allPosts', desc: '', args: []);
  }

  /// `Home Services`
  String get homeServices {
    return Intl.message(
      'Home Services',
      name: 'homeServices',
      desc: '',
      args: [],
    );
  }

  /// `Apply for Service`
  String get applyForRepair {
    return Intl.message(
      'Apply for Service',
      name: 'applyForRepair',
      desc: '',
      args: [],
    );
  }

  /// `Service Details`
  String get repairDetails {
    return Intl.message(
      'Service Details',
      name: 'repairDetails',
      desc: '',
      args: [],
    );
  }

  /// `No home services or repairs found.`
  String get noRepairsPostedYet {
    return Intl.message(
      'No home services or repairs found.',
      name: 'noRepairsPostedYet',
      desc: '',
      args: [],
    );
  }

  /// `Posted by`
  String get postedBy {
    return Intl.message('Posted by', name: 'postedBy', desc: '', args: []);
  }

  /// `My Repairs`
  String get myRepairs {
    return Intl.message('My Repairs', name: 'myRepairs', desc: '', args: []);
  }

  /// `My Services`
  String get myServices {
    return Intl.message('My Services', name: 'myServices', desc: '', args: []);
  }

  /// `Post a Repair Request`
  String get postRepairRequest {
    return Intl.message(
      'Post a Repair Request',
      name: 'postRepairRequest',
      desc: '',
      args: [],
    );
  }

  /// `Verification required`
  String get verificationRequiredRepair {
    return Intl.message(
      'Verification required',
      name: 'verificationRequiredRepair',
      desc: '',
      args: [],
    );
  }

  /// `Verify your account before posting repair requests.`
  String get verificationRequiredRepairMessage {
    return Intl.message(
      'Verify your account before posting repair requests.',
      name: 'verificationRequiredRepairMessage',
      desc: '',
      args: [],
    );
  }

  /// `Upload documents`
  String get uploadDocumentsActionRepair {
    return Intl.message(
      'Upload documents',
      name: 'uploadDocumentsActionRepair',
      desc: '',
      args: [],
    );
  }

  /// `Title must be 3-120 characters`
  String get repairTitleLengthError {
    return Intl.message(
      'Title must be 3-120 characters',
      name: 'repairTitleLengthError',
      desc: '',
      args: [],
    );
  }

  /// `Select one skill`
  String get selectRepairSkill {
    return Intl.message(
      'Select one skill',
      name: 'selectRepairSkill',
      desc: '',
      args: [],
    );
  }

  /// `Description is required and must be 2000 characters or fewer`
  String get repairDescriptionError {
    return Intl.message(
      'Description is required and must be 2000 characters or fewer',
      name: 'repairDescriptionError',
      desc: '',
      args: [],
    );
  }

  /// `Location is required`
  String get repairLocationRequired {
    return Intl.message(
      'Location is required',
      name: 'repairLocationRequired',
      desc: '',
      args: [],
    );
  }

  /// `Enter a number 0 or greater`
  String get repairBudgetNumberError {
    return Intl.message(
      'Enter a number 0 or greater',
      name: 'repairBudgetNumberError',
      desc: '',
      args: [],
    );
  }

  /// `Must be greater than or equal to min`
  String get repairBudgetRangeError {
    return Intl.message(
      'Must be greater than or equal to min',
      name: 'repairBudgetRangeError',
      desc: '',
      args: [],
    );
  }

  /// `This stays hidden until a worker is accepted.`
  String get repairContactPhoneHelper {
    return Intl.message(
      'This stays hidden until a worker is accepted.',
      name: 'repairContactPhoneHelper',
      desc: '',
      args: [],
    );
  }

  /// `Repair posted successfully`
  String get repairPostedSuccess {
    return Intl.message(
      'Repair posted successfully',
      name: 'repairPostedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Repair updated successfully`
  String get repairUpdatedSuccess {
    return Intl.message(
      'Repair updated successfully',
      name: 'repairUpdatedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `No repair requests yet.`
  String get noRepairRequestsYet {
    return Intl.message(
      'No repair requests yet.',
      name: 'noRepairRequestsYet',
      desc: '',
      args: [],
    );
  }

  /// `Edit Repair Request`
  String get editRepairRequest {
    return Intl.message(
      'Edit Repair Request',
      name: 'editRepairRequest',
      desc: '',
      args: [],
    );
  }

  /// `Cancel Request`
  String get cancelRepairRequest {
    return Intl.message(
      'Cancel Request',
      name: 'cancelRepairRequest',
      desc: '',
      args: [],
    );
  }

  /// `View Applicants ({count})`
  String viewApplicantsCount(Object count) {
    return Intl.message(
      'View Applicants ($count)',
      name: 'viewApplicantsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Coming in next phase`
  String get comingNextPhase {
    return Intl.message(
      'Coming in next phase',
      name: 'comingNextPhase',
      desc: '',
      args: [],
    );
  }

  /// `Home Repairs`
  String get homeRepairs {
    return Intl.message(
      'Home Repairs',
      name: 'homeRepairs',
      desc: '',
      args: [],
    );
  }

  /// `Job Applications`
  String get jobApplications {
    return Intl.message(
      'Job Applications',
      name: 'jobApplications',
      desc: '',
      args: [],
    );
  }

  /// `Repair Applications`
  String get repairApplications {
    return Intl.message(
      'Repair Applications',
      name: 'repairApplications',
      desc: '',
      args: [],
    );
  }

  /// `Apply for Repair`
  String get applyForRepairAction {
    return Intl.message(
      'Apply for Repair',
      name: 'applyForRepairAction',
      desc: '',
      args: [],
    );
  }

  /// `You have already applied to this repair request.`
  String get alreadyAppliedRepair {
    return Intl.message(
      'You have already applied to this repair request.',
      name: 'alreadyAppliedRepair',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw Application?`
  String get withdrawRepairApplicationConfirmTitle {
    return Intl.message(
      'Withdraw Application?',
      name: 'withdrawRepairApplicationConfirmTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to withdraw your application for this repair request?`
  String get withdrawRepairApplicationConfirmMessage {
    return Intl.message(
      'Are you sure you want to withdraw your application for this repair request?',
      name: 'withdrawRepairApplicationConfirmMessage',
      desc: '',
      args: [],
    );
  }

  /// `Phone number copied to clipboard!`
  String get phoneCopied {
    return Intl.message(
      'Phone number copied to clipboard!',
      name: 'phoneCopied',
      desc: '',
      args: [],
    );
  }

  /// `Call Homeowner`
  String get callHomeowner {
    return Intl.message(
      'Call Homeowner',
      name: 'callHomeowner',
      desc: '',
      args: [],
    );
  }

  /// `Copy Phone Number`
  String get copyPhone {
    return Intl.message(
      'Copy Phone Number',
      name: 'copyPhone',
      desc: '',
      args: [],
    );
  }

  /// `Contact Information`
  String get contactInformation {
    return Intl.message(
      'Contact Information',
      name: 'contactInformation',
      desc: '',
      args: [],
    );
  }

  /// `New`
  String get newLabel {
    return Intl.message('New', name: 'newLabel', desc: '', args: []);
  }

  /// `({count} reviews)`
  String reviewsCount(Object count) {
    return Intl.message(
      '($count reviews)',
      name: 'reviewsCount',
      desc: '',
      args: [count],
    );
  }

  /// `No repair applications found for this filter.`
  String get noRepairApplicationsFound {
    return Intl.message(
      'No repair applications found for this filter.',
      name: 'noRepairApplicationsFound',
      desc: '',
      args: [],
    );
  }

  /// `Filter Repairs`
  String get filterRepairs {
    return Intl.message(
      'Filter Repairs',
      name: 'filterRepairs',
      desc: '',
      args: [],
    );
  }

  /// `Min Budget (EGP)`
  String get minBudgetLabel {
    return Intl.message(
      'Min Budget (EGP)',
      name: 'minBudgetLabel',
      desc: '',
      args: [],
    );
  }

  /// `Clear Filters`
  String get clearFilters {
    return Intl.message(
      'Clear Filters',
      name: 'clearFilters',
      desc: '',
      args: [],
    );
  }

  /// `Apply Filters`
  String get applyFilters {
    return Intl.message(
      'Apply Filters',
      name: 'applyFilters',
      desc: '',
      args: [],
    );
  }

  /// `Submit Review`
  String get submitReview {
    return Intl.message(
      'Submit Review',
      name: 'submitReview',
      desc: '',
      args: [],
    );
  }

  /// `Rate your experience (1 - 5 stars):`
  String get rateYourExperience {
    return Intl.message(
      'Rate your experience (1 - 5 stars):',
      name: 'rateYourExperience',
      desc: '',
      args: [],
    );
  }

  /// `Write your comments or feedback (optional)...`
  String get writeCommentsFeedback {
    return Intl.message(
      'Write your comments or feedback (optional)...',
      name: 'writeCommentsFeedback',
      desc: '',
      args: [],
    );
  }

  /// `Review submitted successfully!`
  String get reviewSubmittedSuccess {
    return Intl.message(
      'Review submitted successfully!',
      name: 'reviewSubmittedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Review Worker`
  String get reviewWorker {
    return Intl.message(
      'Review Worker',
      name: 'reviewWorker',
      desc: '',
      args: [],
    );
  }

  /// `Review Homeowner`
  String get reviewHomeowner {
    return Intl.message(
      'Review Homeowner',
      name: 'reviewHomeowner',
      desc: '',
      args: [],
    );
  }

  /// `User Reviews`
  String get userReviews {
    return Intl.message(
      'User Reviews',
      name: 'userReviews',
      desc: '',
      args: [],
    );
  }

  /// `{count} Reviews Total`
  String reviewsTotal(Object count) {
    return Intl.message(
      '$count Reviews Total',
      name: 'reviewsTotal',
      desc: '',
      args: [count],
    );
  }

  /// `No reviews yet`
  String get noReviewsYet {
    return Intl.message(
      'No reviews yet',
      name: 'noReviewsYet',
      desc: '',
      args: [],
    );
  }

  /// `My Ratings & Reviews`
  String get myRatingsReviews {
    return Intl.message(
      'My Ratings & Reviews',
      name: 'myRatingsReviews',
      desc: '',
      args: [],
    );
  }

  /// `View your public homeowner reviews`
  String get viewPublicHomeownerReviews {
    return Intl.message(
      'View your public homeowner reviews',
      name: 'viewPublicHomeownerReviews',
      desc: '',
      args: [],
    );
  }

  /// `Account Verified`
  String get accountVerified {
    return Intl.message(
      'Account Verified',
      name: 'accountVerified',
      desc: '',
      args: [],
    );
  }

  /// `Upload verification documents`
  String get uploadVerificationDocuments {
    return Intl.message(
      'Upload verification documents',
      name: 'uploadVerificationDocuments',
      desc: '',
      args: [],
    );
  }

  /// `Accepting this worker will assign the repair request to them and automatically reject other applicants.`
  String get acceptApplicantConfirmContent {
    return Intl.message(
      'Accepting this worker will assign the repair request to them and automatically reject other applicants.',
      name: 'acceptApplicantConfirmContent',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
