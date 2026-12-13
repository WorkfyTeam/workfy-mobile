class ApiConstants {
  // Base URL (overridable via --dart-define=BASE_URL=http://10.0.2.2:3000/api/v1)
  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'https://workfy-backend-production.up.railway.app/api/v1',
  );

  static const Duration connectionTimeout = Duration(seconds: 45);
  static const Duration receiveTimeout = Duration(seconds: 45);

  // Auth Endpoints
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String emailAvailability = '/auth/email-availability';
  static const String me = '/auth/me';

  // Seeker Endpoints
  static const String seekerProfile = '/seeker/profile';

  // Business Endpoints
  static const String businessProfile = '/business/profile';
  static const String businessCreateJob = '/business/jobs';
  static const String businessGetJobs = '/business/jobs';
  static String businessJobById(String id) => '/business/jobs/$id';
  static String jobApplicants(String jobId) =>
      '/business/jobs/$jobId/applicants';
  static String updateApplicationStatus(String id) =>
      '/business/applications/$id/status';

  // Document Endpoints
  static const String documents = '/documents';
  static const String myDocuments = '/documents/me';

  // Skills Endpoints
  static const String skills = '/skills';

  // Public Jobs Endpoints
  static const String jobs = '/jobs';
  static String jobById(String id) => '/jobs/$id';

  // Application Endpoints
  static const String applications = '/applications';
  static const String myApplications = '/applications/me';
  static String applicationById(String id) => '/applications/$id';

  // Repair Request Endpoints (Homeowner & Seeker)
  static const String repairs = '/repairs';
  static const String myRepairs = '/repairs/mine';
  static String repairById(String id) => '/repairs/$id';
  static String repairApplicants(String repairId) =>
      '/repairs/$repairId/applicants';
  static String completeRepair(String repairId) =>
      '/repairs/$repairId/complete';
  static String applyToRepair(String repairId) => '/repairs/$repairId/apply';
  static String reviewRepair(String repairId) => '/repairs/$repairId/review';

  // Repair Application & Reviews Endpoints
  static const String myRepairApplications = '/repair-applications/me';
  static String acceptRepairApplication(String id) =>
      '/repair-applications/$id/accept';
  static String rejectRepairApplication(String id) =>
      '/repair-applications/$id/reject';
  static String withdrawRepairApplication(String id) =>
      '/repair-applications/$id/withdraw';
  static String userReviews(String userId) => '/users/$userId/reviews';
}
