// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(skill) => "Add \"${skill}\"";

  static String m1(count) => "${count} Applicants";

  static String m2(count) => "${count} applications";

  static String m3(email) => "Copied email (${email}) to clipboard";

  static String m4(applicationsCount) => "${applicationsCount} Applied";

  static String m5(day) => "Day ${day}";

  static String m6(status) => "Decision: ${status}";

  static String m7(jobTitle) =>
      "Are you sure you want to delete \"${jobTitle}\"? This action cannot be undone.";

  static String m8(docs) =>
      "Please upload all required documents. Missing: ${docs}.";

  static String m9(currentPage, totalPages) =>
      "Page ${currentPage} of ${totalPages}";

  static String m10(count) => "(${count} reviews)";

  static String m11(count) => "${count} Reviews";

  static String m12(count) => "${count} Reviews Total";

  static String m13(skillNum) => "Skill ${skillNum}";

  static String m14(step, finalStep) => "Step ${step} of ${finalStep}";

  static String m15(date) => "Submitted on ${date}";

  static String m16(date) => "Updated on ${date}";

  static String m17(count) => "View Applicants (${count})";

  static String m18(count) => "View Applicants (${count})";

  static String m19(userName) => "Welcome back, ${userName}!";

  static String m20(jobTitle) =>
      "Your application for ${jobTitle} has been recorded.";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "aboutTheJob": MessageLookupByLibrary.simpleMessage("About the job"),
    "accept": MessageLookupByLibrary.simpleMessage("Accept"),
    "acceptApplicantConfirmContent": MessageLookupByLibrary.simpleMessage(
      "Accepting this worker will assign the repair request to them and automatically reject other applicants.",
    ),
    "acceptApplicantConfirmMessage": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to accept this candidate for the position?",
    ),
    "acceptApplicantConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Accept Applicant?",
    ),
    "accountVerified": MessageLookupByLibrary.simpleMessage("Account Verified"),
    "addAnotherSkill": MessageLookupByLibrary.simpleMessage(
      "Add another skill",
    ),
    "addRepairSkill": m0,
    "allJobs": MessageLookupByLibrary.simpleMessage("All Jobs"),
    "allPosts": MessageLookupByLibrary.simpleMessage("All Posts"),
    "alreadyAppliedRepair": MessageLookupByLibrary.simpleMessage(
      "You have already applied to this repair request.",
    ),
    "appName": MessageLookupByLibrary.simpleMessage("WorkBridge"),
    "appPreferences": MessageLookupByLibrary.simpleMessage("App Preferences"),
    "appTitle": MessageLookupByLibrary.simpleMessage("WorkBridge Platform"),
    "applicantProfile": MessageLookupByLibrary.simpleMessage(
      "Applicant Profile",
    ),
    "applicantsCountLabel": m1,
    "applicationDetails": MessageLookupByLibrary.simpleMessage(
      "Application Details",
    ),
    "applicationSent": MessageLookupByLibrary.simpleMessage("Application sent"),
    "applicationTimeline": MessageLookupByLibrary.simpleMessage(
      "Application Timeline",
    ),
    "applications": MessageLookupByLibrary.simpleMessage("Applications"),
    "applicationsCount": m2,
    "applyFilters": MessageLookupByLibrary.simpleMessage("Apply Filters"),
    "applyForPosition": MessageLookupByLibrary.simpleMessage(
      "Apply for this position",
    ),
    "applyForRepair": MessageLookupByLibrary.simpleMessage("Apply for Service"),
    "applyForRepairAction": MessageLookupByLibrary.simpleMessage(
      "Apply for Repair",
    ),
    "arabic": MessageLookupByLibrary.simpleMessage("Arabic"),
    "availabilitySchedule": MessageLookupByLibrary.simpleMessage(
      "Availability Schedule",
    ),
    "backToHome": MessageLookupByLibrary.simpleMessage("Back to home"),
    "badgeConnected": MessageLookupByLibrary.simpleMessage("Connected"),
    "badgeExploreJobs": MessageLookupByLibrary.simpleMessage("Explore Jobs"),
    "badgeFastGigs": MessageLookupByLibrary.simpleMessage("Fast Gigs"),
    "badgeQualityRepair": MessageLookupByLibrary.simpleMessage(
      "Quality Repair",
    ),
    "badgeSecure": MessageLookupByLibrary.simpleMessage("Secure"),
    "badgeVerifiedTechs": MessageLookupByLibrary.simpleMessage(
      "Verified Techs",
    ),
    "basicInfoSection": MessageLookupByLibrary.simpleMessage("Basic Info"),
    "basicInformation": MessageLookupByLibrary.simpleMessage(
      "Basic Information",
    ),
    "bio": MessageLookupByLibrary.simpleMessage("Bio"),
    "budgetLabel": MessageLookupByLibrary.simpleMessage("Budget"),
    "budgetMaxLabel": MessageLookupByLibrary.simpleMessage("Budget max (EGP)"),
    "budgetMinLabel": MessageLookupByLibrary.simpleMessage("Budget min (EGP)"),
    "businessDetails": MessageLookupByLibrary.simpleMessage("Business Details"),
    "businessName": MessageLookupByLibrary.simpleMessage("Business Name"),
    "businessNameHint": MessageLookupByLibrary.simpleMessage(
      "e.g. Acme Tech Solutions",
    ),
    "businessNameLengthError": MessageLookupByLibrary.simpleMessage(
      "Business name must be at least 2 characters",
    ),
    "businessOwner": MessageLookupByLibrary.simpleMessage("Business Owner"),
    "callHomeowner": MessageLookupByLibrary.simpleMessage("Call Homeowner"),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "cancelRepairRequest": MessageLookupByLibrary.simpleMessage(
      "Cancel Request",
    ),
    "cancelRequestConfirmMessage": MessageLookupByLibrary.simpleMessage(
      "This request cannot be reopened.",
    ),
    "cancelRequestConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Cancel request?",
    ),
    "captureWithCamera": MessageLookupByLibrary.simpleMessage(
      "Capture with camera",
    ),
    "changeLanguage": MessageLookupByLibrary.simpleMessage("Change language"),
    "chatPrototype": MessageLookupByLibrary.simpleMessage("Chat (Prototype)"),
    "choosePath": MessageLookupByLibrary.simpleMessage("Choose your path"),
    "city": MessageLookupByLibrary.simpleMessage("City"),
    "clearEndDateTooltip": MessageLookupByLibrary.simpleMessage(
      "Clear end date",
    ),
    "clearFilters": MessageLookupByLibrary.simpleMessage("Clear Filters"),
    "comingNextPhase": MessageLookupByLibrary.simpleMessage(
      "Coming in next phase",
    ),
    "compensationAndPositionsSection": MessageLookupByLibrary.simpleMessage(
      "Compensation & Positions",
    ),
    "completeYourProfile": MessageLookupByLibrary.simpleMessage(
      "Complete Your Profile",
    ),
    "confirmPasswordField": MessageLookupByLibrary.simpleMessage(
      "Confirm password",
    ),
    "contactBusiness": MessageLookupByLibrary.simpleMessage("Contact Business"),
    "contactCandidate": MessageLookupByLibrary.simpleMessage(
      "Contact Candidate (Email)",
    ),
    "contactInformation": MessageLookupByLibrary.simpleMessage(
      "Contact Information",
    ),
    "contactPhoneLabel": MessageLookupByLibrary.simpleMessage("Contact phone"),
    "continueKeyword": MessageLookupByLibrary.simpleMessage("Continue"),
    "continueLoginWithOptions": MessageLookupByLibrary.simpleMessage(
      "OR CONTINUE WITH",
    ),
    "continueSignupWithOptions": MessageLookupByLibrary.simpleMessage(
      "OR SIGN UP WITH",
    ),
    "copiedEmailToClipboard": m3,
    "copyPhone": MessageLookupByLibrary.simpleMessage("Copy Phone Number"),
    "createSecurePassword": MessageLookupByLibrary.simpleMessage(
      "Create a secure password",
    ),
    "criminalRecord": MessageLookupByLibrary.simpleMessage("Criminal Record"),
    "currentlyAppliedCount": m4,
    "dark": MessageLookupByLibrary.simpleMessage("Dark"),
    "darkMode": MessageLookupByLibrary.simpleMessage("Dark Mode"),
    "dateOfBirth": MessageLookupByLibrary.simpleMessage("Date of Birth"),
    "dayNumber": m5,
    "decisionLabel": m6,
    "delete": MessageLookupByLibrary.simpleMessage("Delete"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("Delete account"),
    "deleteAccountConfirmMessage": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to delete your account?",
    ),
    "deleteAccountConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Delete your account",
    ),
    "deleteJobConfirmMessage": m7,
    "deleteJobConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Delete Job?",
    ),
    "deleteJobTooltip": MessageLookupByLibrary.simpleMessage("Delete job"),
    "documentAlreadyUploaded": MessageLookupByLibrary.simpleMessage(
      "Document already uploaded.",
    ),
    "documentUploadedSuccess": MessageLookupByLibrary.simpleMessage(
      "Document uploaded successfully",
    ),
    "due": MessageLookupByLibrary.simpleMessage("Due"),
    "editBio": MessageLookupByLibrary.simpleMessage("Edit Bio"),
    "editRepairRequest": MessageLookupByLibrary.simpleMessage(
      "Edit Repair Request",
    ),
    "egyptPhoneCode": MessageLookupByLibrary.simpleMessage("Egypt (+20)"),
    "email": MessageLookupByLibrary.simpleMessage("Email"),
    "emailAddress": MessageLookupByLibrary.simpleMessage("Email Address"),
    "emailExample": MessageLookupByLibrary.simpleMessage("email@exmaple.com"),
    "endDateBeforeStartError": MessageLookupByLibrary.simpleMessage(
      "End date must be on or after start date",
    ),
    "endDateLabel": MessageLookupByLibrary.simpleMessage("End Date (Optional)"),
    "english": MessageLookupByLibrary.simpleMessage("English"),
    "enterValidNumberError": MessageLookupByLibrary.simpleMessage(
      "Enter a valid number",
    ),
    "enterYourPassword": MessageLookupByLibrary.simpleMessage(
      "Enter your password",
    ),
    "error": MessageLookupByLibrary.simpleMessage("Error"),
    "errorConfirmPasswordField": MessageLookupByLibrary.simpleMessage(
      "Password must be 8 length",
    ),
    "errorCouldNotConnect": MessageLookupByLibrary.simpleMessage(
      "Error: Couldn\'t connect",
    ),
    "errorEmailField": MessageLookupByLibrary.simpleMessage(
      "Enter a valid email",
    ),
    "errorFieldIsEmpty": MessageLookupByLibrary.simpleMessage(
      "This field can\'t be empty",
    ),
    "errorNameField": MessageLookupByLibrary.simpleMessage("Name is invalid"),
    "errorPhoneOrEmailField": MessageLookupByLibrary.simpleMessage(
      "Enter a valid phone number or email",
    ),
    "exploreOpportunities": MessageLookupByLibrary.simpleMessage(
      "Explore opportunities",
    ),
    "filterRepairs": MessageLookupByLibrary.simpleMessage("Filter Repairs"),
    "findYourNextGreatHire": MessageLookupByLibrary.simpleMessage(
      "Find your next great hire",
    ),
    "firstName": MessageLookupByLibrary.simpleMessage("First name"),
    "forgotPassword": MessageLookupByLibrary.simpleMessage("Forgot password?"),
    "friday": MessageLookupByLibrary.simpleMessage("Friday"),
    "gender": MessageLookupByLibrary.simpleMessage("Gender"),
    "haveLoginAccount": MessageLookupByLibrary.simpleMessage(
      "Already Registered?",
    ),
    "haveNoLoginAccount": MessageLookupByLibrary.simpleMessage(
      "Don\'t have an account?",
    ),
    "hello": MessageLookupByLibrary.simpleMessage("Hello"),
    "hirePathSubtitle": MessageLookupByLibrary.simpleMessage(
      "If you are a Business owner or a Contractor",
    ),
    "hirePathTitle": MessageLookupByLibrary.simpleMessage("I Want to Hire"),
    "home": MessageLookupByLibrary.simpleMessage("Home"),
    "homeRepairs": MessageLookupByLibrary.simpleMessage("Home Repairs"),
    "homeServicePathSubtitle": MessageLookupByLibrary.simpleMessage(
      "Post a home repair issue and choose the best technician to fix it.",
    ),
    "homeServicePathTitle": MessageLookupByLibrary.simpleMessage(
      "I Need a Home Service",
    ),
    "homeServices": MessageLookupByLibrary.simpleMessage("Home Services"),
    "homeowner": MessageLookupByLibrary.simpleMessage("Homeowner"),
    "industry": MessageLookupByLibrary.simpleMessage("Industry"),
    "industryHint": MessageLookupByLibrary.simpleMessage(
      "e.g. Technology, Retail, Hospitality",
    ),
    "introGetStarted": MessageLookupByLibrary.simpleMessage("Get Started"),
    "introNext": MessageLookupByLibrary.simpleMessage("Next"),
    "introSkip": MessageLookupByLibrary.simpleMessage("Skip"),
    "introSlide1Subtitle": MessageLookupByLibrary.simpleMessage(
      "The all-in-one platform connecting job seekers, business owners, and service requesters seamlessly.",
    ),
    "introSlide1Title": MessageLookupByLibrary.simpleMessage(
      "Welcome to WorkBridge",
    ),
    "introSlide2Subtitle": MessageLookupByLibrary.simpleMessage(
      "Find full-time careers or flexible freelance gigs that match your exact skills and location.",
    ),
    "introSlide2Title": MessageLookupByLibrary.simpleMessage(
      "Discover Gigs & Jobs",
    ),
    "introSlide3Subtitle": MessageLookupByLibrary.simpleMessage(
      "Request trusted technicians for home or business repairs, or offer your services on demand.",
    ),
    "introSlide3Title": MessageLookupByLibrary.simpleMessage(
      "Fast & Reliable Repairs",
    ),
    "jobApplicants": MessageLookupByLibrary.simpleMessage("Job Applicants"),
    "jobApplications": MessageLookupByLibrary.simpleMessage("Job Applications"),
    "jobDeletedSuccess": MessageLookupByLibrary.simpleMessage(
      "Job deleted successfully",
    ),
    "jobDescription": MessageLookupByLibrary.simpleMessage("Description"),
    "jobDescriptionHint": MessageLookupByLibrary.simpleMessage(
      "Describe the role, responsibilities, and requirements...",
    ),
    "jobDescriptionRequiredError": MessageLookupByLibrary.simpleMessage(
      "Description is required",
    ),
    "jobDetails": MessageLookupByLibrary.simpleMessage("Job Details"),
    "jobDetailsAndApply": MessageLookupByLibrary.simpleMessage(
      "Job details & Apply",
    ),
    "jobPosition": MessageLookupByLibrary.simpleMessage("Job Position"),
    "jobPostedSuccess": MessageLookupByLibrary.simpleMessage(
      "Job posted successfully!",
    ),
    "jobPreferencesSkills": MessageLookupByLibrary.simpleMessage(
      "Job Preferences & Skills",
    ),
    "jobPreferencesSkillsSubtitle": MessageLookupByLibrary.simpleMessage(
      "including the fields and skills you have mastered in each area.",
    ),
    "jobSeeker": MessageLookupByLibrary.simpleMessage("Job Seeker"),
    "jobStatusClosed": MessageLookupByLibrary.simpleMessage("Closed"),
    "jobStatusFilled": MessageLookupByLibrary.simpleMessage("Filled"),
    "jobStatusOpen": MessageLookupByLibrary.simpleMessage("Open"),
    "jobTitle": MessageLookupByLibrary.simpleMessage("Job Title"),
    "jobTitleHint": MessageLookupByLibrary.simpleMessage(
      "e.g. Product Designer",
    ),
    "jobTitleMinLengthError": MessageLookupByLibrary.simpleMessage(
      "Job title must be at least 3 characters",
    ),
    "jobTypeInformalFullTime": MessageLookupByLibrary.simpleMessage(
      "Informal Full Time",
    ),
    "jobTypeLabel": MessageLookupByLibrary.simpleMessage("Job Type"),
    "jobTypePartTime": MessageLookupByLibrary.simpleMessage("Part Time"),
    "jobTypeSide": MessageLookupByLibrary.simpleMessage("Side Gig"),
    "jobTypeTemp": MessageLookupByLibrary.simpleMessage("Temporary"),
    "jobTypesPreferred": MessageLookupByLibrary.simpleMessage(
      "Job Types Preferred",
    ),
    "jobs": MessageLookupByLibrary.simpleMessage("Jobs"),
    "keepRequest": MessageLookupByLibrary.simpleMessage("Keep"),
    "language": MessageLookupByLibrary.simpleMessage("Language"),
    "lastName": MessageLookupByLibrary.simpleMessage("Last name"),
    "light": MessageLookupByLibrary.simpleMessage("Light"),
    "locationHint": MessageLookupByLibrary.simpleMessage(
      "e.g. Cairo or Remote",
    ),
    "locationLabel": MessageLookupByLibrary.simpleMessage("Location"),
    "locationRequiredError": MessageLookupByLibrary.simpleMessage(
      "Location is required",
    ),
    "login": MessageLookupByLibrary.simpleMessage("Log in"),
    "loginScreenFooterTerms": MessageLookupByLibrary.simpleMessage(
      "By logging in, you agree to WorkBridge’s",
    ),
    "loginSubtitle": MessageLookupByLibrary.simpleMessage(
      "Welcome back! Sign in to access your jobs, gigs, and services",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("Log out"),
    "logoutConfirmMessage": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to log out of your account?",
    ),
    "logoutConfirmTitle": MessageLookupByLibrary.simpleMessage("Log out?"),
    "mainSkill": MessageLookupByLibrary.simpleMessage("Main Skill"),
    "makeSureInternetConnection": MessageLookupByLibrary.simpleMessage(
      "Check your internet connection and try again",
    ),
    "markAsCompleted": MessageLookupByLibrary.simpleMessage(
      "Mark as Completed",
    ),
    "markAsCompletedMessage": MessageLookupByLibrary.simpleMessage(
      "Confirming completion lets both you and the worker leave a review.",
    ),
    "markAsCompletedQuestion": MessageLookupByLibrary.simpleMessage(
      "Mark as Completed?",
    ),
    "messages": MessageLookupByLibrary.simpleMessage("Messages"),
    "minBudgetHint": MessageLookupByLibrary.simpleMessage("e.g. 200"),
    "minBudgetLabel": MessageLookupByLibrary.simpleMessage("Min Budget (EGP)"),
    "missingDocumentsError": m8,
    "monday": MessageLookupByLibrary.simpleMessage("Monday"),
    "myApplications": MessageLookupByLibrary.simpleMessage("My Applications"),
    "myPostedJobs": MessageLookupByLibrary.simpleMessage("My Posted Jobs"),
    "myPostedJobsOnly": MessageLookupByLibrary.simpleMessage("My Posted Jobs"),
    "myProfile": MessageLookupByLibrary.simpleMessage("My Profile"),
    "myRatingsReviews": MessageLookupByLibrary.simpleMessage(
      "My Ratings & Reviews",
    ),
    "myRepairs": MessageLookupByLibrary.simpleMessage("My Repairs"),
    "myServices": MessageLookupByLibrary.simpleMessage("My Services"),
    "nationalIDCard": MessageLookupByLibrary.simpleMessage("National ID Card"),
    "nationalIdBack": MessageLookupByLibrary.simpleMessage(
      "National ID (Back)",
    ),
    "nationalIdFront": MessageLookupByLibrary.simpleMessage(
      "National ID (Front)",
    ),
    "networkConnectionError": MessageLookupByLibrary.simpleMessage(
      "Network connection error",
    ),
    "networkError": MessageLookupByLibrary.simpleMessage(
      "Please check your internet connection",
    ),
    "newLabel": MessageLookupByLibrary.simpleMessage("New"),
    "next": MessageLookupByLibrary.simpleMessage("Next"),
    "nextPage": MessageLookupByLibrary.simpleMessage("Next"),
    "nextSignupStep": MessageLookupByLibrary.simpleMessage(
      "Next: Complete some details",
    ),
    "noApplicantsFound": MessageLookupByLibrary.simpleMessage(
      "No Applicants Found",
    ),
    "noApplicantsFoundSub": MessageLookupByLibrary.simpleMessage(
      "No candidates match this filter for this job.",
    ),
    "noApplicationsFound": MessageLookupByLibrary.simpleMessage(
      "No Applications Found",
    ),
    "noApplicationsFoundSub": MessageLookupByLibrary.simpleMessage(
      "You have not submitted any applications for this filter.",
    ),
    "noAppliesYet": MessageLookupByLibrary.simpleMessage("No applies yet"),
    "noAvailableDescriptionForJob": MessageLookupByLibrary.simpleMessage(
      "No description provided for this job role.",
    ),
    "noBioAddedYet": MessageLookupByLibrary.simpleMessage("No bio added yet"),
    "noEmailAvailable": MessageLookupByLibrary.simpleMessage(
      "No email address available",
    ),
    "noJobsPostedYet": MessageLookupByLibrary.simpleMessage(
      "No jobs posted yet.",
    ),
    "noRepairApplicationsFound": MessageLookupByLibrary.simpleMessage(
      "No repair applications found for this filter.",
    ),
    "noRepairRequestsYet": MessageLookupByLibrary.simpleMessage(
      "No repair requests yet.",
    ),
    "noRepairsPostedYet": MessageLookupByLibrary.simpleMessage(
      "No home services or repairs found.",
    ),
    "noReviewsYet": MessageLookupByLibrary.simpleMessage("No reviews yet"),
    "noSkillsAvailable": MessageLookupByLibrary.simpleMessage(
      "No skills available.",
    ),
    "noSkillsSelectedPrompt": MessageLookupByLibrary.simpleMessage(
      "No skills selected yet. Tap below to pick from available skills.",
    ),
    "notFoundRoute": MessageLookupByLibrary.simpleMessage(
      "Looks like you got lost!",
    ),
    "notSpecified": MessageLookupByLibrary.simpleMessage("Not specified"),
    "pageInfo": m9,
    "passwordField": MessageLookupByLibrary.simpleMessage("Password"),
    "passwordRuleMinLength": MessageLookupByLibrary.simpleMessage(
      "8+ characters",
    ),
    "passwordRuleNumberOrSymbol": MessageLookupByLibrary.simpleMessage(
      "Contains number or symbol",
    ),
    "passwordRuleUpperAndLower": MessageLookupByLibrary.simpleMessage(
      "Upper & lower case",
    ),
    "passwordStrength": MessageLookupByLibrary.simpleMessage(
      "Password Strength",
    ),
    "payMaxHint": MessageLookupByLibrary.simpleMessage("e.g. 8000"),
    "payMaxLabel": MessageLookupByLibrary.simpleMessage("Pay Max (EGP)"),
    "payMaxLessThanMinError": MessageLookupByLibrary.simpleMessage(
      "Must be ≥ Pay Min",
    ),
    "payMinHint": MessageLookupByLibrary.simpleMessage("e.g. 5000"),
    "payMinLabel": MessageLookupByLibrary.simpleMessage("Pay Min (EGP)"),
    "payNonNegativeError": MessageLookupByLibrary.simpleMessage(
      "Must be 0 or greater",
    ),
    "payPeriodDay": MessageLookupByLibrary.simpleMessage("Per Day"),
    "payPeriodHour": MessageLookupByLibrary.simpleMessage("Per Hour"),
    "payPeriodLabel": MessageLookupByLibrary.simpleMessage("Pay Period"),
    "payPeriodMonth": MessageLookupByLibrary.simpleMessage("Per Month"),
    "payPeriodProject": MessageLookupByLibrary.simpleMessage("Per Project"),
    "payPeriodWeek": MessageLookupByLibrary.simpleMessage("Per Week"),
    "phoneCopied": MessageLookupByLibrary.simpleMessage(
      "Phone number copied to clipboard!",
    ),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("Phone Number"),
    "phoneOrEmailField": MessageLookupByLibrary.simpleMessage(
      "Phone number or email",
    ),
    "phoneOrEmailFieldHint": MessageLookupByLibrary.simpleMessage(
      "01● ●●● ●●●● or email",
    ),
    "photoPickerOpenError": MessageLookupByLibrary.simpleMessage(
      "Could not open the photo picker.",
    ),
    "photoPickerUnavailable": MessageLookupByLibrary.simpleMessage(
      "Photo picker is unavailable. Restart the app and try again.",
    ),
    "photoSelected": MessageLookupByLibrary.simpleMessage("Photo selected"),
    "pickFromGallery": MessageLookupByLibrary.simpleMessage(
      "Pick from gallery",
    ),
    "positionsCountLabel": MessageLookupByLibrary.simpleMessage(
      "Positions Count",
    ),
    "positionsCountMinError": MessageLookupByLibrary.simpleMessage(
      "At least 1 position is required",
    ),
    "postAJob": MessageLookupByLibrary.simpleMessage("Post a job"),
    "postJob": MessageLookupByLibrary.simpleMessage("Post Job"),
    "postJobEmptySubtitle": MessageLookupByLibrary.simpleMessage(
      "Post a job to start receiving applicant submissions.",
    ),
    "postRepairRequest": MessageLookupByLibrary.simpleMessage(
      "Post a Repair Request",
    ),
    "posted": MessageLookupByLibrary.simpleMessage("Posted"),
    "postedBy": MessageLookupByLibrary.simpleMessage("Posted by"),
    "postedJobsAndApplicants": MessageLookupByLibrary.simpleMessage(
      "Posted Jobs & Applicants",
    ),
    "preferencesSkills": MessageLookupByLibrary.simpleMessage(
      "Preferences & Skills",
    ),
    "previousPage": MessageLookupByLibrary.simpleMessage("Previous"),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "profile": MessageLookupByLibrary.simpleMessage("Profile"),
    "publicJobsFeedComingSoon": MessageLookupByLibrary.simpleMessage(
      "Public Jobs Feed Coming Soon!",
    ),
    "rateYourExperience": MessageLookupByLibrary.simpleMessage(
      "Rate your experience (1 - 5 stars):",
    ),
    "reEnterPassword": MessageLookupByLibrary.simpleMessage(
      "Re-enter your password",
    ),
    "reject": MessageLookupByLibrary.simpleMessage("Reject"),
    "rejectApplicantConfirmMessage": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to reject this candidate application?",
    ),
    "rejectApplicantConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Reject Applicant?",
    ),
    "rememberCheckbox": MessageLookupByLibrary.simpleMessage("Remember me"),
    "removePhoto": MessageLookupByLibrary.simpleMessage("Remove photo"),
    "repairApplications": MessageLookupByLibrary.simpleMessage(
      "Repair Applications",
    ),
    "repairBudgetNumberError": MessageLookupByLibrary.simpleMessage(
      "Enter a number 0 or greater",
    ),
    "repairBudgetRangeError": MessageLookupByLibrary.simpleMessage(
      "Must be greater than or equal to min",
    ),
    "repairCancelledSuccess": MessageLookupByLibrary.simpleMessage(
      "Service request cancelled.",
    ),
    "repairContactPhoneHelper": MessageLookupByLibrary.simpleMessage(
      "This stays hidden until a worker is accepted.",
    ),
    "repairDescriptionError": MessageLookupByLibrary.simpleMessage(
      "Description is required and must be 2000 characters or fewer",
    ),
    "repairDescriptionLabel": MessageLookupByLibrary.simpleMessage(
      "Description",
    ),
    "repairDetails": MessageLookupByLibrary.simpleMessage("Service Details"),
    "repairLocationRequired": MessageLookupByLibrary.simpleMessage(
      "Location is required",
    ),
    "repairMarkedCompletedSuccess": MessageLookupByLibrary.simpleMessage(
      "Repair marked as completed!",
    ),
    "repairNoMatchingSkills": MessageLookupByLibrary.simpleMessage(
      "No matching skills found.",
    ),
    "repairPostedSuccess": MessageLookupByLibrary.simpleMessage(
      "Repair posted successfully",
    ),
    "repairSkillAdded": MessageLookupByLibrary.simpleMessage("Skill added"),
    "repairSkillLimitReached": MessageLookupByLibrary.simpleMessage(
      "You can add up to 10 skills.",
    ),
    "repairSkillSearchHint": MessageLookupByLibrary.simpleMessage(
      "Search skills",
    ),
    "repairSkillsHint": MessageLookupByLibrary.simpleMessage(
      "Choose up to 10 skills to help match your request.",
    ),
    "repairStatusAssigned": MessageLookupByLibrary.simpleMessage("Assigned"),
    "repairStatusCancelled": MessageLookupByLibrary.simpleMessage("Cancelled"),
    "repairStatusCompleted": MessageLookupByLibrary.simpleMessage("Completed"),
    "repairStatusOpen": MessageLookupByLibrary.simpleMessage("Open"),
    "repairTitleLabel": MessageLookupByLibrary.simpleMessage(
      "What service you need?",
    ),
    "repairTitleLengthError": MessageLookupByLibrary.simpleMessage(
      "Title must be 3-120 characters",
    ),
    "repairUpdatedSuccess": MessageLookupByLibrary.simpleMessage(
      "Repair updated successfully",
    ),
    "requiredDocuments": MessageLookupByLibrary.simpleMessage(
      "Required Documents",
    ),
    "requiredDocumentsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Please upload clear photos to verify your identity",
    ),
    "requiredSkillsSection": MessageLookupByLibrary.simpleMessage(
      "Required Skills",
    ),
    "retry": MessageLookupByLibrary.simpleMessage("Retry"),
    "reviewHomeowner": MessageLookupByLibrary.simpleMessage("Review Homeowner"),
    "reviewSubmittedSuccess": MessageLookupByLibrary.simpleMessage(
      "Review submitted successfully!",
    ),
    "reviewWorker": MessageLookupByLibrary.simpleMessage("Review Worker"),
    "reviewsCount": m10,
    "reviewsCountLabel": m11,
    "reviewsTotal": m12,
    "sampleImageLoadError": MessageLookupByLibrary.simpleMessage(
      "Could not load the sample image.",
    ),
    "saturday": MessageLookupByLibrary.simpleMessage("Saturday"),
    "save": MessageLookupByLibrary.simpleMessage("Save"),
    "saved": MessageLookupByLibrary.simpleMessage("Saved"),
    "scheduleSection": MessageLookupByLibrary.simpleMessage("Schedule"),
    "searchJobs": MessageLookupByLibrary.simpleMessage(
      "Search jobs, skills, or companies...",
    ),
    "selectAtLeastOneSkill": MessageLookupByLibrary.simpleMessage(
      "Please select at least 1 skill",
    ),
    "selectDateHint": MessageLookupByLibrary.simpleMessage("Select date"),
    "selectJobToViewApplicants": MessageLookupByLibrary.simpleMessage(
      "Select a job to view and manage candidate applications.",
    ),
    "selectRepairSkill": MessageLookupByLibrary.simpleMessage(
      "Select one skill",
    ),
    "selectSkills": MessageLookupByLibrary.simpleMessage("Select Skills"),
    "selectYourGender": MessageLookupByLibrary.simpleMessage(
      "Select Your Gender",
    ),
    "selectYourLocation": MessageLookupByLibrary.simpleMessage(
      "Select Your Location",
    ),
    "sendApplication": MessageLookupByLibrary.simpleMessage("Send application"),
    "serverError": MessageLookupByLibrary.simpleMessage(
      "A server error occurred",
    ),
    "shareDetailsAndReachCandidates": MessageLookupByLibrary.simpleMessage(
      "Share details and reach qualified candidates.",
    ),
    "signup": MessageLookupByLibrary.simpleMessage("Sign up"),
    "signupScreenFooterTerms": MessageLookupByLibrary.simpleMessage(
      "By signing up, you agree to WorkBridge’s",
    ),
    "signupSubtitle1": MessageLookupByLibrary.simpleMessage(
      "Enter your credentials to discover gigs and jobs across Egypt.",
    ),
    "signupSubtitle2": MessageLookupByLibrary.simpleMessage(
      "Select your primary role. You can interact with other features later.",
    ),
    "signupSubtitle3": MessageLookupByLibrary.simpleMessage(
      "Tell us a bit about yourself to unlock matched gigs, full-time jobs, and shifts across Egypt.",
    ),
    "signupSubtitle3BusinessProfile": MessageLookupByLibrary.simpleMessage(
      "Provide your company details to post jobs, discover Egyptian talent, and manage hiring across all governorates.",
    ),
    "signupTitle1": MessageLookupByLibrary.simpleMessage("Create Your Account"),
    "signupTitle2": MessageLookupByLibrary.simpleMessage(
      "How do you plan to use WorkBridge?",
    ),
    "signupTitle3": MessageLookupByLibrary.simpleMessage(
      "Complete Your Profile",
    ),
    "signupTitle3BusinessProfile": MessageLookupByLibrary.simpleMessage(
      "Set Up Business Profile",
    ),
    "skill": m13,
    "skillRequiredLabel": MessageLookupByLibrary.simpleMessage("Skill *"),
    "skills": MessageLookupByLibrary.simpleMessage("Skills"),
    "skillsLoadFailed": MessageLookupByLibrary.simpleMessage(
      "Failed to load skills. Please try again.",
    ),
    "skipForNow": MessageLookupByLibrary.simpleMessage("Skip for now"),
    "somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Something went wrong",
    ),
    "splashLoadingState1": MessageLookupByLibrary.simpleMessage(
      "Starting WorkBridge",
    ),
    "splashLoadingState2": MessageLookupByLibrary.simpleMessage(
      "Loading app configuration",
    ),
    "splashLoadingState3": MessageLookupByLibrary.simpleMessage(
      "Checking credentials",
    ),
    "splashLoadingState4": MessageLookupByLibrary.simpleMessage("Ready"),
    "splashLoadingStateDefault": MessageLookupByLibrary.simpleMessage(
      "Initializing...",
    ),
    "startDateLabel": MessageLookupByLibrary.simpleMessage("Start Date"),
    "statusAccepted": MessageLookupByLibrary.simpleMessage("Accepted"),
    "statusApplied": MessageLookupByLibrary.simpleMessage("Applied"),
    "statusCompleted": MessageLookupByLibrary.simpleMessage("Completed"),
    "statusRejected": MessageLookupByLibrary.simpleMessage("Rejected"),
    "statusWithdrawn": MessageLookupByLibrary.simpleMessage("Withdrawn"),
    "step": m14,
    "step1": MessageLookupByLibrary.simpleMessage("Account Credentials"),
    "step2": MessageLookupByLibrary.simpleMessage("Select Your Role"),
    "step3": MessageLookupByLibrary.simpleMessage("Personal Details"),
    "submitReview": MessageLookupByLibrary.simpleMessage("Submit Review"),
    "submittedOnDate": m15,
    "sunday": MessageLookupByLibrary.simpleMessage("Sunday"),
    "supportedFormats": MessageLookupByLibrary.simpleMessage(
      "Supported formats: JPG, PNG, PDF (Max 5MB each)",
    ),
    "system": MessageLookupByLibrary.simpleMessage("System"),
    "termsOfService": MessageLookupByLibrary.simpleMessage("Terms of Service"),
    "theme": MessageLookupByLibrary.simpleMessage("Theme"),
    "thursday": MessageLookupByLibrary.simpleMessage("Thursday"),
    "totalRequestedForPosition": MessageLookupByLibrary.simpleMessage(
      "Total workers requested for this position",
    ),
    "tryMockPhoto": MessageLookupByLibrary.simpleMessage("Try mock photo"),
    "tuesday": MessageLookupByLibrary.simpleMessage("Tuesday"),
    "unableToLoadRepairs": MessageLookupByLibrary.simpleMessage(
      "Unable to load repairs",
    ),
    "updatedOnDate": m16,
    "uploadCriminalRecordSubtitle": MessageLookupByLibrary.simpleMessage(
      "Upload a recent police clearance certificate",
    ),
    "uploadDocuments": MessageLookupByLibrary.simpleMessage("Upload Documents"),
    "uploadDocumentsAction": MessageLookupByLibrary.simpleMessage(
      "Upload Documents",
    ),
    "uploadDocumentsActionRepair": MessageLookupByLibrary.simpleMessage(
      "Upload documents",
    ),
    "uploadFile": MessageLookupByLibrary.simpleMessage("Upload File"),
    "uploadID": MessageLookupByLibrary.simpleMessage("Upload ID Card"),
    "uploadIdBackSubtitle": MessageLookupByLibrary.simpleMessage(
      "Upload back side of your ID",
    ),
    "uploadIdFrontSubtitle": MessageLookupByLibrary.simpleMessage(
      "Upload front side of your ID",
    ),
    "uploadVerificationDocuments": MessageLookupByLibrary.simpleMessage(
      "Upload verification documents",
    ),
    "user": MessageLookupByLibrary.simpleMessage("User"),
    "userReviews": MessageLookupByLibrary.simpleMessage("User Reviews"),
    "verificationRequiredBannerMessage": MessageLookupByLibrary.simpleMessage(
      "Account verification is required before publishing jobs. Upload your verification documents to get verified.",
    ),
    "verificationRequiredDialogMessage": MessageLookupByLibrary.simpleMessage(
      "Your business account must be verified to post jobs. Please upload your verification documents to continue.",
    ),
    "verificationRequiredRepair": MessageLookupByLibrary.simpleMessage(
      "Verification required",
    ),
    "verificationRequiredRepairMessage": MessageLookupByLibrary.simpleMessage(
      "Verify your account before posting repair requests.",
    ),
    "verificationRequiredTitle": MessageLookupByLibrary.simpleMessage(
      "Account Verification Required",
    ),
    "version": MessageLookupByLibrary.simpleMessage("App Version"),
    "viewApplicants": m17,
    "viewApplicantsCount": m18,
    "viewApplicantsLabel": MessageLookupByLibrary.simpleMessage(
      "View Applicants",
    ),
    "viewPublicHomeownerReviews": MessageLookupByLibrary.simpleMessage(
      "View your public homeowner reviews",
    ),
    "viewReviews": MessageLookupByLibrary.simpleMessage("View Reviews"),
    "weCurrentlyExpandingJobMarketplaceForJobSeekers":
        MessageLookupByLibrary.simpleMessage(
          "We are currently expanding the job marketplace for job seekers.",
        ),
    "wednesday": MessageLookupByLibrary.simpleMessage("Wednesday"),
    "welcomeUser": m19,
    "whatWeCallYouSignup": MessageLookupByLibrary.simpleMessage(
      "What shall we call you?",
    ),
    "withdrawAcceptedServiceMessage": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to withdraw from this accepted service? The homeowner will be notified.",
    ),
    "withdrawAcceptedServiceTitle": MessageLookupByLibrary.simpleMessage(
      "Withdraw from this service?",
    ),
    "withdrawApplication": MessageLookupByLibrary.simpleMessage(
      "Withdraw Application",
    ),
    "withdrawApplicationConfirmMessage": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to withdraw your application for this position? This action cannot be undone.",
    ),
    "withdrawApplicationConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Withdraw Application?",
    ),
    "withdrawRepairApplicationConfirmMessage":
        MessageLookupByLibrary.simpleMessage(
          "Are you sure you want to withdraw your application for this repair request?",
        ),
    "withdrawRepairApplicationConfirmTitle":
        MessageLookupByLibrary.simpleMessage("Withdraw Application?"),
    "withdrawSuccess": MessageLookupByLibrary.simpleMessage(
      "Application withdrawn successfully",
    ),
    "workPathSubtitle": MessageLookupByLibrary.simpleMessage(
      "If you are seeking a flexible job opportunities",
    ),
    "workPathTitle": MessageLookupByLibrary.simpleMessage("I Want to Work"),
    "writeCommentsFeedback": MessageLookupByLibrary.simpleMessage(
      "Write your comments or feedback (optional)...",
    ),
    "youAreAllSet": MessageLookupByLibrary.simpleMessage("You\'re all set!"),
    "yourApplicationForJobRecorded": m20,
    "yourEmail": MessageLookupByLibrary.simpleMessage("your@email.com"),
    "yourFirstName": MessageLookupByLibrary.simpleMessage("Your first name"),
    "yourLastName": MessageLookupByLibrary.simpleMessage("Your last name"),
    "yourSkills": MessageLookupByLibrary.simpleMessage("Your Skills"),
  };
}
