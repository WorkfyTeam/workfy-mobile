class ApiConstants {
  // Base URL (overridable via --dart-define=BASE_URL=http://10.0.2.2:3000/api/v1)
  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'https://workfy-backend-temp.vercel.app/api/v1',
  );

  static const Duration connectionTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  // Auth Endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String currentUserEssentialData = '/auth/me';
  static const String profile = '/profiles/me';

  // Jobs Endpoints
  static const String jobs = '/jobs';
}
