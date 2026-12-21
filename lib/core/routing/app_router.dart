import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/features/applications/domain/entities/application_entity.dart';
import 'package:workbridge/features/applications/presentation/pages/applications_screen.dart';
import 'package:workbridge/features/applications/presentation/pages/business_owner/applicant_details_screen.dart';
import 'package:workbridge/features/applications/presentation/pages/business_owner/job_applicants_screen.dart';
import 'package:workbridge/features/applications/presentation/pages/job_seeker/seeker_application_details_screen.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/auth/presentation/pages/login/login_screen.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/signup_screen.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/steps/choose_path_step.dart';
import 'package:workbridge/features/complete_profile_details/presentation/complete_profile_details.dart';
import 'package:workbridge/features/home/presentation/pages/home_screen.dart';
import 'package:workbridge/features/introduction/presentation/pages/introduction_screen.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/presentation/pages/job_details_screen.dart';
import 'package:workbridge/features/jobs/presentation/pages/post_job_screen.dart';
import 'package:workbridge/features/profile/presentation/pages/profile_screen.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_application_entity.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/presentation/pages/homeowner/create_edit_repair_screen.dart';
import 'package:workbridge/features/repairs/presentation/pages/homeowner/owner_repair_details_screen.dart';
import 'package:workbridge/features/repairs/presentation/pages/homeowner/repair_applicant_details_screen.dart';
import 'package:workbridge/features/repairs/presentation/pages/homeowner/repair_applicants_screen.dart';
import 'package:workbridge/features/repairs/presentation/pages/seeker/repair_details_screen.dart';
import 'package:workbridge/features/repairs/presentation/pages/shared/user_reviews_screen.dart';
import 'package:workbridge/features/splash/presentation/pages/splash_screen.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/injection_container.dart';

abstract class AppRoutes {
  static const String splash = '/';
  static const String introduction = '/introduction';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String saved = '/saved';
  static const String applications = '/applications';
  static const String seekerApplicationDetails = '/applications/seeker-details';
  static const String jobApplicants = '/applications/job-applicants';
  static const String applicantDetails = '/applications/applicant-details';
  static const String messages = '/messages';
  static const String profile = '/profile';
  static const String completeProfileDetails = '/complete-profile-details';
  static const String postJob = '/post-job';
  static const String applyToJob = '/jobs/apply';
  static const String createRepair = '/repairs/create';
  static const String editRepair = '/repairs/edit';
  static const String repairDetails = '/repairs/details';
  static const String seekerRepairDetails = '/repairs/seeker-details';
  static const String repairApplicants = '/repairs/applicants';
  static const String repairApplicantDetails = '/repairs/applicant-details';
  static const String userReviews = '/users/reviews';
}

class AppRouter {
  static String? _requireAuthenticated() {
    if (!sl.isRegistered<AuthBloc>()) return AppRoutes.login;
    return sl<AuthBloc>().state is AuthAuthenticated ? null : AppRoutes.login;
  }

  static Widget _buildErrorScaffold(
    BuildContext context, {
    String fallbackRoute = AppRoutes.home,
  }) {
    return Scaffold(
      body: SafeArea(
        child: CustomErrorWidget(
          title: S.of(context).error,
          message: S.of(context).notFoundRoute,
          onRetry: () => context.go(fallbackRoute),
        ),
      ),
    );
  }

  static String? _requireRole(Set<Role> allowedRoles) {
    if (!sl.isRegistered<AuthBloc>()) return AppRoutes.login;
    final authState = sl<AuthBloc>().state;
    if (authState is! AuthAuthenticated) return AppRoutes.login;
    if (!allowedRoles.contains(authState.user.role)) {
      return AppRoutes.home;
    }
    return null;
  }

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    errorBuilder: (context, state) =>
        _buildErrorScaffold(context, fallbackRoute: AppRoutes.splash),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.introduction,
        name: 'introduction',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const IntroductionScreen(),
          transitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),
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
      GoRoute(
        path: AppRoutes.signup,
        name: 'signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: AppRoutes.completeProfileDetails,
        name: 'completeProfileDetails',
        pageBuilder: (context, state) {
          final extra = state.extra;
          UserPath role = UserPath.businessOwner;

          if (extra is UserPath) {
            role = extra;
          } else if (extra is Role) {
            role = extra == Role.businessOwner
                ? UserPath.jobSeeker
                : UserPath.businessOwner;
          } else if (extra is String) {
            if (extra == 'business_owner') {
              role = UserPath.jobSeeker;
            } else {
              role = UserPath.businessOwner;
            }
          }

          final stepParam = int.tryParse(
            state.uri.queryParameters['step'] ?? '',
          );
          final initialStep = stepParam ?? 0;

          return CustomTransitionPage(
            key: state.pageKey,
            child: CompleteProfileDetails(role: role, initialStep: initialStep),
            transitionDuration: const Duration(milliseconds: 300),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
          );
        },
      ),
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        redirect: (_, _) => _requireAuthenticated(),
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
        path: AppRoutes.applications,
        name: 'applications',
        redirect: (_, _) => _requireAuthenticated(),
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const ApplicationsScreen(),
          transitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),
      GoRoute(
        path: AppRoutes.profile,
        name: 'profile',
        redirect: (_, _) => _requireAuthenticated(),
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const ProfileScreen(),
          transitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),
      GoRoute(
        path: AppRoutes.seekerApplicationDetails,
        name: 'seekerApplicationDetails',
        redirect: (_, _) => _requireRole({Role.jobSeeker}),
        builder: (context, state) {
          final extra = state.extra;
          if (extra is! ApplicationEntity) {
            return _buildErrorScaffold(context);
          }
          return SeekerApplicationDetailsScreen(application: extra);
        },
      ),
      GoRoute(
        path: AppRoutes.jobApplicants,
        name: 'jobApplicants',
        redirect: (_, _) => _requireRole({Role.businessOwner}),
        builder: (context, state) {
          final extra = state.extra;
          if (extra is! JobEntity) {
            return _buildErrorScaffold(context);
          }
          return JobApplicantsScreen(job: extra);
        },
      ),
      GoRoute(
        path: AppRoutes.applicantDetails,
        name: 'applicantDetails',
        redirect: (_, _) => _requireRole({Role.businessOwner}),
        builder: (context, state) {
          final extra = state.extra;
          if (extra is! ApplicationEntity) {
            return _buildErrorScaffold(context);
          }
          return ApplicantDetailsScreen(application: extra);
        },
      ),
      GoRoute(
        path: AppRoutes.postJob,
        name: 'postJob',
        redirect: (_, _) => _requireRole({Role.businessOwner}),
        builder: (context, state) => const PostJobScreen(),
      ),
      GoRoute(
        path: AppRoutes.createRepair,
        name: 'createRepair',
        redirect: (_, _) => _requireRole({Role.homeowner}),
        builder: (context, state) => const CreateEditRepairScreen(),
      ),
      GoRoute(
        path: AppRoutes.editRepair,
        name: 'editRepair',
        redirect: (_, _) => _requireRole({Role.homeowner}),
        builder: (context, state) {
          final extra = state.extra;
          if (extra is! RepairRequestEntity) {
            return _buildErrorScaffold(context);
          }
          return CreateEditRepairScreen(existingRepair: extra);
        },
      ),
      GoRoute(
        path: AppRoutes.repairDetails,
        name: 'repairDetails',
        redirect: (_, _) => _requireRole({Role.homeowner}),
        builder: (context, state) {
          final extra = state.extra;
          if (extra is! RepairRequestEntity) {
            return _buildErrorScaffold(context);
          }
          return OwnerRepairDetailsScreen(repair: extra);
        },
      ),
      GoRoute(
        path: AppRoutes.seekerRepairDetails,
        name: 'seekerRepairDetails',
        redirect: (_, _) => _requireRole({Role.jobSeeker}),
        builder: (context, state) {
          final extra = state.extra;
          if (extra is! String || extra.isEmpty) {
            return _buildErrorScaffold(context);
          }
          return SeekerRepairDetailsScreen(repairId: extra);
        },
      ),
      GoRoute(
        path: AppRoutes.repairApplicants,
        name: 'repairApplicants',
        redirect: (_, _) => _requireRole({Role.homeowner}),
        builder: (context, state) {
          final extra = state.extra;
          if (extra is! RepairRequestEntity) {
            return _buildErrorScaffold(context);
          }
          return RepairApplicantsScreen(repair: extra);
        },
      ),
      GoRoute(
        path: AppRoutes.repairApplicantDetails,
        name: 'repairApplicantDetails',
        redirect: (_, _) => _requireRole({Role.homeowner}),
        builder: (context, state) {
          final extra = state.extra;
          if (extra is! Map<String, dynamic> ||
              extra['repair'] is! RepairRequestEntity ||
              extra['applicant'] is! RepairApplicationEntity) {
            return _buildErrorScaffold(context);
          }
          return RepairApplicantDetailsScreen(
            repair: extra['repair'] as RepairRequestEntity,
            applicant: extra['applicant'] as RepairApplicationEntity,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.userReviews,
        name: 'userReviews',
        builder: (context, state) {
          final extra = state.extra;
          if (extra is! Map<String, dynamic> ||
              extra['userId'] is! String ||
              (extra['userId'] as String).isEmpty) {
            return _buildErrorScaffold(context);
          }
          return UserReviewsScreen(
            userId: extra['userId'] as String,
            userName: extra['userName'] as String?,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.applyToJob,
        name: 'applyToJob',
        redirect: (_, _) => _requireRole({Role.jobSeeker}),
        builder: (context, state) {
          final extra = state.extra;
          if (extra is! JobEntity) {
            return _buildErrorScaffold(context);
          }
          return ApplyToJobScreen(job: extra);
        },
      ),
    ],
  );
}
