// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SEn extends S {
  SEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'WorkBridge';

  @override
  String get appTitle => 'WorkBridge Platform';

  @override
  String get splashLoadingState1 => 'Starting WorkBridge';

  @override
  String get splashLoadingState2 => 'Loading app configuration';

  @override
  String get splashLoadingState3 => 'Checking credentials';

  @override
  String get splashLoadingState4 => 'Ready';

  @override
  String get splashLoadingStateDefault => 'Initializing...';

  @override
  String get loginSubtitle =>
      'Welcome back! Sign in to access your jobs, gigs, and services';

  @override
  String get egyptPhoneCode => 'Egypt (+20)';

  @override
  String get phoneOrEmailField => 'Phone number or email';

  @override
  String get phoneOrEmailFieldHint => '01● ●●● ●●●● or email';

  @override
  String get emailExample => 'email@exmaple.com';

  @override
  String get yourEmail => 'your@email.com';

  @override
  String get emailAddress => 'Email Address';

  @override
  String get email => 'Email';

  @override
  String get passwordField => 'Password';

  @override
  String get enterYourPassword => 'Enter your password';

  @override
  String get confirmPasswordField => 'Confirm password';

  @override
  String get createSecurePassword => 'Create a secure password';

  @override
  String get reEnterPassword => 'Re-enter your password';

  @override
  String get errorEmailField => 'Enter a valid email';

  @override
  String get errorConfirmPasswordField => 'Password must be 8 length';

  @override
  String get errorFieldIsEmpty => 'This field can\'t be empty';

  @override
  String get errorPhoneOrEmailField => 'Enter a valid phone number or email';

  @override
  String get rememberCheckbox => 'Remember me';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get login => 'Log in';

  @override
  String get signup => 'Sign up';

  @override
  String get next => 'Next';

  @override
  String get continueLoginWithOptions => 'OR CONTINUE WITH';

  @override
  String get continueSignupWithOptions => 'OR SIGN UP WITH';

  @override
  String get haveNoLoginAccount => 'Don\'t have an account?';

  @override
  String get haveLoginAccount => 'Already Registered?';

  @override
  String get loginScreenFooterTerms =>
      'By logging in, you agree to WorkBridge’s';

  @override
  String get signupScreenFooterTerms =>
      'By signing up, you agree to WorkBridge’s';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String welcomeUser(String userName) {
    return 'Welcome back, $userName!';
  }

  @override
  String get jobs => 'Jobs';

  @override
  String get searchJobs => 'Search jobs, skills, or companies...';

  @override
  String get retry => 'Retry';

  @override
  String get serverError => 'A server error occurred';

  @override
  String get networkError => 'Please check your internet connection';

  @override
  String get changeLanguage => 'Change language';

  @override
  String get notFoundRoute => 'Looks like you got lost!';

  @override
  String step(int step, int finalStep) {
    return 'Step $step of $finalStep';
  }

  @override
  String get step1 => 'Account Credentials';

  @override
  String get step2 => 'Select Your Role';

  @override
  String get step3 => 'Personal Details';

  @override
  String get signupTitle1 => 'Create Your Account';

  @override
  String get signupSubtitle1 =>
      'Enter your credentials to discover gigs and jobs across Egypt.';

  @override
  String get signupTitle2 => 'How do you plan to use WorkBridge?';

  @override
  String get signupSubtitle2 =>
      'Select your primary role. You can interact with other features later.';

  @override
  String get signupTitle3 => 'Complete Your Profile';

  @override
  String get signupSubtitle3 =>
      'Tell us a bit about yourself to unlock matched gigs, full-time jobs, and shifts across Egypt.';

  @override
  String get signupTitle3BusinessProfile => 'Set Up Business Profile';

  @override
  String get signupSubtitle3BusinessProfile =>
      'Provide your company details to post jobs, discover Egyptian talent, and manage hiring across all governorates.';

  @override
  String get choosePath => 'Choose your path';

  @override
  String get workPathTitle => 'I Want to Work';

  @override
  String get workPathSubtitle =>
      'If you are seeking a flexible job opportunities';

  @override
  String get hirePathTitle => 'I Want to Hire';

  @override
  String get hirePathSubtitle => 'If you are a Business owner or a Contractor';

  @override
  String get continueKeyword => 'Continue';

  @override
  String get firstName => 'First name';

  @override
  String get yourFirstName => 'Your first name';

  @override
  String get lastName => 'Last name';

  @override
  String get yourLastName => 'Your last name';

  @override
  String get errorNameField => 'Name is invalid';

  @override
  String get nextSignupStep => 'Next: Complete some details';

  @override
  String get errorCouldNotConnect => 'Error: Couldn\'t connect';

  @override
  String get makeSureInternetConnection =>
      'Check your internet connection and try again';

  @override
  String get error => 'Error';

  @override
  String get whatWeCallYouSignup => 'What shall we call you?';

  @override
  String get passwordStrength => 'Password Strength';

  @override
  String get passwordRuleMinLength => '8+ characters';

  @override
  String get passwordRuleNumberOrSymbol => 'Contains number or symbol';

  @override
  String get passwordRuleUpperAndLower => 'Upper & lower case';

  @override
  String get home => 'Home';

  @override
  String get saved => 'Saved';

  @override
  String get applications => 'Applications';

  @override
  String get messages => 'Messages';

  @override
  String get profile => 'Profile';

  @override
  String get completeYourProfile => 'Complete Your Profile';

  @override
  String get basicInformation => 'Basic Information';

  @override
  String get preferencesSkills => 'Preferences & Skills';

  @override
  String get jobPreferencesSkills => 'Job Preferences & Skills';

  @override
  String get jobPreferencesSkillsSubtitle =>
      'including the fields and skills you have mastered in each area.';

  @override
  String get selectSkills => 'Select Skills';

  @override
  String get jobTypesPreferred => 'Job Types Preferred';

  @override
  String get yourSkills => 'Your Skills';

  @override
  String get noSkillsSelectedPrompt =>
      'No skills selected yet. Tap below to pick from available skills.';

  @override
  String get requiredDocuments => 'Required Documents';

  @override
  String get uploadDocuments => 'Upload Documents';

  @override
  String get requiredDocumentsSubtitle =>
      'Please upload clear photos to verify your identity';

  @override
  String get nationalIDCard => 'National ID Card';

  @override
  String get uploadID => 'Upload ID Card';

  @override
  String get criminalRecord => 'Criminal Record';

  @override
  String get uploadFile => 'Upload File';

  @override
  String get supportedFormats =>
      'Supported formats: JPG, PNG, PDF (Max 5MB each)';

  @override
  String get city => 'City';

  @override
  String get selectYourLocation => 'Select Your Location';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get gender => 'Gender';

  @override
  String get selectYourGender => 'Select Your Gender';

  @override
  String get mainSkill => 'Main Skill';

  @override
  String skill(Object skillNum) {
    return 'Skill $skillNum';
  }

  @override
  String get addAnotherSkill => 'Add another skill';

  @override
  String get dateOfBirth => 'Date of Birth';

  @override
  String get save => 'Save';

  @override
  String get skipForNow => 'Skip for now';

  @override
  String get networkConnectionError => 'Network connection error';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get applicationSent => 'Application sent';

  @override
  String get jobDetailsAndApply => 'Job details & Apply';

  @override
  String get totalRequestedForPosition =>
      'Total workers requested for this position';

  @override
  String get aboutTheJob => 'About the job';

  @override
  String get noAvailableDescriptionForJob =>
      'No description provided for this job role.';

  @override
  String get applyForPosition => 'Apply for this position';

  @override
  String get sendApplication => 'Send application';

  @override
  String get youAreAllSet => 'You\'re all set!';

  @override
  String get backToHome => 'Back to home';

  @override
  String yourApplicationForJobRecorded(String jobTitle) {
    return 'Your application for $jobTitle has been recorded.';
  }

  @override
  String get postJob => 'Post Job';

  @override
  String get postAJob => 'Post a job';

  @override
  String get findYourNextGreatHire => 'Find your next great hire';

  @override
  String get shareDetailsAndReachCandidates =>
      'Share details and reach qualified candidates.';

  @override
  String get verificationRequiredTitle => 'Account Verification Required';

  @override
  String get verificationRequiredBannerMessage =>
      'Account verification is required before publishing jobs. Upload your verification documents to get verified.';

  @override
  String get verificationRequiredDialogMessage =>
      'Your business account must be verified to post jobs. Please upload your verification documents to continue.';

  @override
  String get uploadDocumentsAction => 'Upload Documents';

  @override
  String get cancel => 'Cancel';

  @override
  String get basicInfoSection => 'Basic Info';

  @override
  String get jobTitle => 'Job Title';

  @override
  String get jobTitleHint => 'e.g. Product Designer';

  @override
  String get jobTitleMinLengthError =>
      'Job title must be at least 3 characters';

  @override
  String get jobTypeLabel => 'Job Type';

  @override
  String get jobTypePartTime => 'Part Time';

  @override
  String get jobTypeTemp => 'Temporary';

  @override
  String get jobTypeSide => 'Side Gig';

  @override
  String get jobTypeInformalFullTime => 'Informal Full Time';

  @override
  String get jobDescription => 'Description';

  @override
  String get jobDescriptionHint =>
      'Describe the role, responsibilities, and requirements...';

  @override
  String get jobDescriptionRequiredError => 'Description is required';

  @override
  String get locationLabel => 'Location';

  @override
  String get locationHint => 'e.g. Cairo or Remote';

  @override
  String get locationRequiredError => 'Location is required';

  @override
  String get requiredSkillsSection => 'Required Skills';

  @override
  String get skillsLoadFailed => 'Failed to load skills. Please try again.';

  @override
  String get noSkillsAvailable => 'No skills available.';

  @override
  String get selectAtLeastOneSkill => 'Please select at least 1 skill';

  @override
  String get compensationAndPositionsSection => 'Compensation & Positions';

  @override
  String get payMinLabel => 'Pay Min (EGP)';

  @override
  String get payMaxLabel => 'Pay Max (EGP)';

  @override
  String get payMinHint => 'e.g. 5000';

  @override
  String get payMaxHint => 'e.g. 8000';

  @override
  String get enterValidNumberError => 'Enter a valid number';

  @override
  String get payNonNegativeError => 'Must be 0 or greater';

  @override
  String get payMaxLessThanMinError => 'Must be ≥ Pay Min';

  @override
  String get payPeriodLabel => 'Pay Period';

  @override
  String get payPeriodHour => 'Per Hour';

  @override
  String get payPeriodDay => 'Per Day';

  @override
  String get payPeriodWeek => 'Per Week';

  @override
  String get payPeriodMonth => 'Per Month';

  @override
  String get payPeriodProject => 'Per Project';

  @override
  String get positionsCountLabel => 'Positions Count';

  @override
  String get positionsCountMinError => 'At least 1 position is required';

  @override
  String get scheduleSection => 'Schedule';

  @override
  String get startDateLabel => 'Start Date';

  @override
  String get endDateLabel => 'End Date (Optional)';

  @override
  String get selectDateHint => 'Select date';

  @override
  String get clearEndDateTooltip => 'Clear end date';

  @override
  String get endDateBeforeStartError =>
      'End date must be on or after start date';

  @override
  String get jobPostedSuccess => 'Job posted successfully!';

  @override
  String get hello => 'Hello';

  @override
  String get myPostedJobs => 'My Posted Jobs';

  @override
  String get exploreOpportunities => 'Explore opportunities';

  @override
  String get publicJobsFeedComingSoon => 'Public Jobs Feed Coming Soon!';

  @override
  String get weCurrentlyExpandingJobMarketplaceForJobSeekers =>
      'We are currently expanding the job marketplace for job seekers.';

  @override
  String get noJobsPostedYet => 'No jobs posted yet.';

  @override
  String currentlyAppliedCount(int applicationsCount) {
    return '$applicationsCount Applied';
  }

  @override
  String get due => 'Due';

  @override
  String get posted => 'Posted';

  @override
  String get noAppliesYet => 'No applies yet';

  @override
  String get myApplications => 'My Applications';

  @override
  String get postedJobsAndApplicants => 'Posted Jobs & Applicants';

  @override
  String get selectJobToViewApplicants =>
      'Select a job to view and manage candidate applications.';

  @override
  String get noApplicationsFound => 'No Applications Found';

  @override
  String get noApplicationsFoundSub =>
      'You have not submitted any applications for this filter.';

  @override
  String get noApplicantsFound => 'No Applicants Found';

  @override
  String get noApplicantsFoundSub =>
      'No candidates match this filter for this job.';

  @override
  String get withdrawApplication => 'Withdraw Application';

  @override
  String get withdrawApplicationConfirmTitle => 'Withdraw Application?';

  @override
  String get withdrawApplicationConfirmMessage =>
      'Are you sure you want to withdraw your application for this position? This action cannot be undone.';

  @override
  String get withdrawSuccess => 'Application withdrawn successfully';

  @override
  String get statusApplied => 'Applied';

  @override
  String get statusAccepted => 'Accepted';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get statusWithdrawn => 'Withdrawn';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get accept => 'Accept';

  @override
  String get reject => 'Reject';

  @override
  String get acceptApplicantConfirmTitle => 'Accept Applicant?';

  @override
  String get acceptApplicantConfirmMessage =>
      'Are you sure you want to accept this candidate for the position?';

  @override
  String get rejectApplicantConfirmTitle => 'Reject Applicant?';

  @override
  String get rejectApplicantConfirmMessage =>
      'Are you sure you want to reject this candidate application?';

  @override
  String get contactCandidate => 'Contact Candidate (Email)';

  @override
  String get applicantProfile => 'Applicant Profile';

  @override
  String get availabilitySchedule => 'Availability Schedule';

  @override
  String get applicationTimeline => 'Application Timeline';

  @override
  String get allJobs => 'All Jobs';

  @override
  String get myPostedJobsOnly => 'My Posted Jobs';

  @override
  String get previousPage => 'Previous';

  @override
  String get nextPage => 'Next';

  @override
  String pageInfo(int currentPage, int totalPages) {
    return 'Page $currentPage of $totalPages';
  }

  @override
  String get bio => 'Bio';

  @override
  String get noBioAddedYet => 'No bio added yet';

  @override
  String get editBio => 'Edit Bio';

  @override
  String get businessName => 'Business Name';

  @override
  String get businessNameLengthError =>
      'Business name must be at least 2 characters';

  @override
  String get businessDetails => 'Business Details';

  @override
  String get industry => 'Industry';

  @override
  String get appPreferences => 'App Preferences';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get arabic => 'Arabic';

  @override
  String get english => 'English';

  @override
  String get logout => 'Log out';

  @override
  String get logoutConfirmTitle => 'Log out?';

  @override
  String get logoutConfirmMessage =>
      'Are you sure you want to log out of your account?';

  @override
  String get user => 'User';

  @override
  String get businessOwner => 'Business Owner';

  @override
  String get jobSeeker => 'Job Seeker';

  @override
  String get notSpecified => 'Not specified';

  @override
  String get theme => 'Theme';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get system => 'System';

  @override
  String get language => 'Language';

  @override
  String get jobDetails => 'Job Details';

  @override
  String viewApplicants(int count) {
    return 'View Applicants ($count)';
  }

  @override
  String get chatPrototype => 'Chat (Prototype)';

  @override
  String get homeServicePathTitle => 'I Need a Home Service';

  @override
  String get homeServicePathSubtitle =>
      'Post a home repair issue and choose the best technician to fix it.';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountConfirmTitle => 'Delete your account';

  @override
  String get deleteAccountConfirmMessage =>
      'Are you sure you want to delete your account?';

  @override
  String get allPosts => 'All Posts';

  @override
  String get homeServices => 'Home Services';

  @override
  String get applyForRepair => 'Apply for Service';

  @override
  String get repairDetails => 'Service Details';

  @override
  String get noRepairsPostedYet => 'No home services or repairs found.';

  @override
  String get postedBy => 'Posted by';

  @override
  String get myRepairs => 'My Repairs';

  @override
  String get myServices => 'My Services';

  @override
  String get postRepairRequest => 'Post a Repair Request';

  @override
  String get verificationRequiredRepair => 'Verification required';

  @override
  String get verificationRequiredRepairMessage =>
      'Verify your account before posting repair requests.';

  @override
  String get uploadDocumentsActionRepair => 'Upload documents';

  @override
  String get repairTitleLengthError => 'Title must be 3-120 characters';

  @override
  String get selectRepairSkill => 'Select one skill';

  @override
  String get repairSkillsHint =>
      'Choose up to 10 skills to help match your request.';

  @override
  String get repairSkillSearchHint => 'Search skills';

  @override
  String get repairSkillLimitReached => 'You can add up to 10 skills.';

  @override
  String addRepairSkill(String skill) {
    return 'Add \"$skill\"';
  }

  @override
  String get repairSkillAdded => 'Skill added';

  @override
  String get repairNoMatchingSkills => 'No matching skills found.';

  @override
  String get repairDescriptionError =>
      'Description is required and must be 2000 characters or fewer';

  @override
  String get repairLocationRequired => 'Location is required';

  @override
  String get repairBudgetNumberError => 'Enter a number 0 or greater';

  @override
  String get repairBudgetRangeError => 'Must be greater than or equal to min';

  @override
  String get repairContactPhoneHelper =>
      'This stays hidden until a worker is accepted.';

  @override
  String get repairPostedSuccess => 'Repair posted successfully';

  @override
  String get repairUpdatedSuccess => 'Repair updated successfully';

  @override
  String get noRepairRequestsYet => 'No repair requests yet.';

  @override
  String get editRepairRequest => 'Edit Repair Request';

  @override
  String get cancelRepairRequest => 'Cancel Request';

  @override
  String viewApplicantsCount(Object count) {
    return 'View Applicants ($count)';
  }

  @override
  String get comingNextPhase => 'Coming in next phase';

  @override
  String get homeRepairs => 'Home Repairs';

  @override
  String get jobApplications => 'Job Applications';

  @override
  String get repairApplications => 'Repair Applications';

  @override
  String get applyForRepairAction => 'Apply for Repair';

  @override
  String get alreadyAppliedRepair =>
      'You have already applied to this repair request.';

  @override
  String get withdrawRepairApplicationConfirmTitle => 'Withdraw Application?';

  @override
  String get withdrawRepairApplicationConfirmMessage =>
      'Are you sure you want to withdraw your application for this repair request?';

  @override
  String get withdrawAcceptedServiceTitle => 'Withdraw from this service?';

  @override
  String get withdrawAcceptedServiceMessage =>
      'Are you sure you want to withdraw from this accepted service? The homeowner will be notified.';

  @override
  String get phoneCopied => 'Phone number copied to clipboard!';

  @override
  String get callHomeowner => 'Call Homeowner';

  @override
  String get copyPhone => 'Copy Phone Number';

  @override
  String get contactInformation => 'Contact Information';

  @override
  String get newLabel => 'New';

  @override
  String reviewsCount(Object count) {
    return '($count reviews)';
  }

  @override
  String get noRepairApplicationsFound =>
      'No repair applications found for this filter.';

  @override
  String get filterRepairs => 'Filter Repairs';

  @override
  String get minBudgetLabel => 'Min Budget (EGP)';

  @override
  String get clearFilters => 'Clear Filters';

  @override
  String get applyFilters => 'Apply Filters';

  @override
  String get submitReview => 'Submit Review';

  @override
  String get rateYourExperience => 'Rate your experience (1 - 5 stars):';

  @override
  String get writeCommentsFeedback =>
      'Write your comments or feedback (optional)...';

  @override
  String get reviewSubmittedSuccess => 'Review submitted successfully!';

  @override
  String get reviewWorker => 'Review Worker';

  @override
  String get reviewHomeowner => 'Review Homeowner';

  @override
  String get userReviews => 'User Reviews';

  @override
  String reviewsTotal(Object count) {
    return '$count Reviews Total';
  }

  @override
  String get noReviewsYet => 'No reviews yet';

  @override
  String get myRatingsReviews => 'My Ratings & Reviews';

  @override
  String get viewPublicHomeownerReviews => 'View your public homeowner reviews';

  @override
  String get accountVerified => 'Account Verified';

  @override
  String get uploadVerificationDocuments => 'Upload verification documents';

  @override
  String get acceptApplicantConfirmContent =>
      'Accepting this worker will assign the repair request to them and automatically reject other applicants.';

  @override
  String get homeowner => 'Homeowner';

  @override
  String get myProfile => 'My Profile';

  @override
  String get skills => 'Skills';

  @override
  String copiedEmailToClipboard(String email) {
    return 'Copied email ($email) to clipboard';
  }

  @override
  String get noEmailAvailable => 'No email address available';

  @override
  String get sunday => 'Sunday';

  @override
  String get monday => 'Monday';

  @override
  String get tuesday => 'Tuesday';

  @override
  String get wednesday => 'Wednesday';

  @override
  String get thursday => 'Thursday';

  @override
  String get friday => 'Friday';

  @override
  String get saturday => 'Saturday';

  @override
  String dayNumber(int day) {
    return 'Day $day';
  }

  @override
  String get jobApplicants => 'Job Applicants';

  @override
  String get deleteJobConfirmTitle => 'Delete Job?';

  @override
  String deleteJobConfirmMessage(String jobTitle) {
    return 'Are you sure you want to delete \"$jobTitle\"? This action cannot be undone.';
  }

  @override
  String get delete => 'Delete';

  @override
  String get deleteJobTooltip => 'Delete job';

  @override
  String get jobDeletedSuccess => 'Job deleted successfully';

  @override
  String get postJobEmptySubtitle =>
      'Post a job to start receiving applicant submissions.';

  @override
  String get jobStatusOpen => 'Open';

  @override
  String get jobStatusFilled => 'Filled';

  @override
  String get jobStatusClosed => 'Closed';

  @override
  String applicantsCountLabel(int count) {
    return '$count Applicants';
  }

  @override
  String get viewApplicantsLabel => 'View Applicants';

  @override
  String get applicationDetails => 'Application Details';

  @override
  String get jobPosition => 'Job Position';

  @override
  String submittedOnDate(String date) {
    return 'Submitted on $date';
  }

  @override
  String decisionLabel(String status) {
    return 'Decision: $status';
  }

  @override
  String updatedOnDate(String date) {
    return 'Updated on $date';
  }

  @override
  String get contactBusiness => 'Contact Business';

  @override
  String get pickFromGallery => 'Pick from gallery';

  @override
  String get captureWithCamera => 'Capture with camera';

  @override
  String get tryMockPhoto => 'Try mock photo';

  @override
  String get sampleImageLoadError => 'Could not load the sample image.';

  @override
  String get photoPickerUnavailable =>
      'Photo picker is unavailable. Restart the app and try again.';

  @override
  String get photoPickerOpenError => 'Could not open the photo picker.';

  @override
  String get nationalIdFront => 'National ID (Front)';

  @override
  String get nationalIdBack => 'National ID (Back)';

  @override
  String missingDocumentsError(String docs) {
    return 'Please upload all required documents. Missing: $docs.';
  }

  @override
  String get documentUploadedSuccess => 'Document uploaded successfully';

  @override
  String get documentAlreadyUploaded => 'Document already uploaded.';

  @override
  String get uploadIdFrontSubtitle => 'Upload front side of your ID';

  @override
  String get uploadIdBackSubtitle => 'Upload back side of your ID';

  @override
  String get uploadCriminalRecordSubtitle =>
      'Upload a recent police clearance certificate';

  @override
  String get photoSelected => 'Photo selected';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get businessNameHint => 'e.g. Acme Tech Solutions';

  @override
  String get industryHint => 'e.g. Technology, Retail, Hospitality';

  @override
  String get repairTitleLabel => 'What service you need?';

  @override
  String get repairDescriptionLabel => 'Description';

  @override
  String get skillRequiredLabel => 'Skill *';

  @override
  String get budgetMinLabel => 'Budget min (EGP)';

  @override
  String get budgetMaxLabel => 'Budget max (EGP)';

  @override
  String get budgetLabel => 'Budget';

  @override
  String get contactPhoneLabel => 'Contact phone';

  @override
  String get markAsCompletedQuestion => 'Mark as Completed?';

  @override
  String get markAsCompletedMessage =>
      'Confirming completion lets both you and the worker leave a review.';

  @override
  String get markAsCompleted => 'Mark as Completed';

  @override
  String get repairMarkedCompletedSuccess => 'Repair marked as completed!';

  @override
  String get repairCancelledSuccess => 'Service request cancelled.';

  @override
  String get cancelRequestConfirmTitle => 'Cancel request?';

  @override
  String get cancelRequestConfirmMessage => 'This request cannot be reopened.';

  @override
  String get keepRequest => 'Keep';

  @override
  String get unableToLoadRepairs => 'Unable to load repairs';

  @override
  String applicationsCount(int count) {
    return '$count applications';
  }

  @override
  String get minBudgetHint => 'e.g. 200';

  @override
  String reviewsCountLabel(int count) {
    return '$count Reviews';
  }

  @override
  String get viewReviews => 'View Reviews';

  @override
  String get repairStatusOpen => 'Open';

  @override
  String get repairStatusAssigned => 'Assigned';

  @override
  String get repairStatusCompleted => 'Completed';

  @override
  String get repairStatusCancelled => 'Cancelled';

  @override
  String get version => 'App Version';

  @override
  String get introSkip => 'Skip';

  @override
  String get introNext => 'Next';

  @override
  String get introGetStarted => 'Get Started';

  @override
  String get introSlide1Title => 'Welcome to WorkBridge';

  @override
  String get introSlide1Subtitle =>
      'The all-in-one platform connecting job seekers, business owners, and service requesters seamlessly.';

  @override
  String get introSlide2Title => 'Discover Gigs & Jobs';

  @override
  String get introSlide2Subtitle =>
      'Find full-time careers or flexible freelance gigs that match your exact skills and location.';

  @override
  String get introSlide3Title => 'Fast & Reliable Repairs';

  @override
  String get introSlide3Subtitle =>
      'Request trusted technicians for home or business repairs, or offer your services on demand.';

  @override
  String get badgeConnected => 'Connected';

  @override
  String get badgeExploreJobs => 'Explore Jobs';

  @override
  String get badgeVerifiedTechs => 'Verified Techs';

  @override
  String get badgeSecure => 'Secure';

  @override
  String get badgeFastGigs => 'Fast Gigs';

  @override
  String get badgeQualityRepair => 'Quality Repair';
}
