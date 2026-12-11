class ApiConstants {
  // Base URL (overridable via --dart-define=BASE_URL=http://10.0.2.2:3000/api/v1)
  static const String baseUrl = String.fromEnvironment('BASE_URL', defaultValue: 'https://workfy-backend-temp.vercel.app/api/v1');

  static const Duration connectionTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  // Auth Endpoints
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String emailAvailability = '/auth/email-availability';
  static const String me = '/auth/me';

  // Seeker Endpoints
  static const String seekerProfile = '/seeker/profile';

  // Business Endpoints
  static const String businessProfile = '/business/profile';
  static const String businessCreateJob = '/business/create-job';
  static const String businessGetJobs = '/business/jobs';

  // Document Endpoints
  static const String documents = '/documents';
  static const String myDocuments = '/documents/me';

  // Skills Endpoints
  static const String skills = '/skills';

  // Application Endpoints
  static const String applications = '/applications';
  static const String myApplications = '/applications/me';
  static String applicationById(String id) => '/applications/$id';
  static String jobApplicants(String jobId) => '/business/jobs/$jobId/applicants';
  static String updateApplicationStatus(String id) => '/business/applications/$id/status';
}
