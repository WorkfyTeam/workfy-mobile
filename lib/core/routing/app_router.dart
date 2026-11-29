import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/features/auth/presentation/pages/login/login_screen.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/signup_screen.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/steps/choose_path.dart';
import 'package:workbridge/features/complete_profile_details/presentation/complete_profile_details.dart';
import 'package:workbridge/features/home/presentation/pages/home_screen.dart';
import 'package:workbridge/features/splash/presentation/pages/splash_screen.dart';
import 'package:workbridge/generated/l10n.dart';

abstract class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String completeProfileDetails = '/complete-profile-details';
}

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    errorBuilder: (context, state) => Scaffold(
      body: SafeArea(
        child: CustomErrorWidget(title: S.of(context).error, message: S.of(context).notFoundRoute, onRetry: () => context.go(AppRoutes.splash)),
      ),
    ),
    routes: [
      GoRoute(path: AppRoutes.splash, name: 'splash', builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const LoginScreen(),
          transitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),
      GoRoute(path: AppRoutes.signup, name: 'signup', builder: (context, state) => const SignupScreen()),
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const HomeScreen(),
          transitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),
      GoRoute(
        path: AppRoutes.completeProfileDetails,
        name: 'completeProfileDetails',
        pageBuilder: (context, state) {
          final role = state.extra as UserPath;
          return CustomTransitionPage(
          key: state.pageKey,
          child: CompleteProfileDetails(role: role),
          transitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );}
      ),
    ],
  );
}
