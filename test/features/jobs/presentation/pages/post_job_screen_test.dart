import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/theme/app_theme.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';
import 'package:workbridge/features/auth/domain/entities/user_entity.dart';
import 'package:workbridge/features/auth/domain/repositories/auth_repository.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_event.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/steps/choose_path_step.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/domain/repositories/job_repository.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';
import 'package:workbridge/features/jobs/presentation/pages/post_job_screen.dart';
import 'package:workbridge/generated/l10n.dart';

class _StubAuthRepository implements AuthRepository {
  UserEntity user;
  _StubAuthRepository(this.user);

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() async => Right(user);

  @override
  Future<Either<Failure, bool>> isEmailExist(String email) async =>
      const Right(false);

  @override
  Future<Either<Failure, UserEntity>> login(
    String email,
    String password, {
    bool rememberMe = false,
  }) async =>
      Right(user);

  @override
  Future<Either<Failure, void>> logout() async => const Right(null);

  @override
  Future<Either<Failure, void>> deleteAccount() async => const Right(null);

  @override
  Future<Either<Failure, UserEntity>> register(
    String firstName,
    String lastName,
    String email,
    String password,
    Role role,
  ) async =>
      Right(user);
}

class _StubJobRepository implements JobRepository {
  Completer<Either<Failure, List<SkillEntity>>>? skillsCompleter;
  Either<Failure, List<SkillEntity>> skillsResult = const Right([
    SkillEntity(id: 'skill-uuid-1', name: 'Barista', category: 'Hospitality'),
    SkillEntity(id: 'skill-uuid-2', name: 'Cashier', category: 'Retail'),
  ]);
  Either<Failure, JobEntity>? createJobResult;
  Either<Failure, List<JobEntity>> myJobsResult = const Right([]);

  int getMyJobsCalls = 0;
  int getSkillsCalls = 0;
  List<String>? lastCreatedSkillIds;
  DateTime? lastCreatedStartDate;
  DateTime? lastCreatedEndDate;

  @override
  Future<Either<Failure, List<SkillEntity>>> getSkills({
    String? category,
  }) async {
    getSkillsCalls++;
    if (skillsCompleter != null) {
      return skillsCompleter!.future;
    }
    return skillsResult;
  }

  @override
  Future<Either<Failure, JobEntity>> createJob({
    required String title,
    required String description,
    required String location,
    required JobType jobType,
    required double payMin,
    required double payMax,
    required PayPeriod payPeriod,
    required int positionsCount,
    required DateTime startDate,
    DateTime? endDate,
    required List<String> skillIds,
  }) async {
    lastCreatedSkillIds = skillIds;
    lastCreatedStartDate = startDate;
    lastCreatedEndDate = endDate;
    return createJobResult!;
  }

  @override
  Future<Either<Failure, List<JobEntity>>> getMyJobs({
    JobStatus? status,
    int page = 1,
    int limit = 20,
  }) async {
    getMyJobsCalls++;
    return myJobsResult;
  }

  @override
  Future<Either<Failure, JobEntity>> updateJob({
    required String id,
    String? title,
    String? description,
    String? location,
    JobType? jobType,
    double? payMin,
    double? payMax,
    PayPeriod? payPeriod,
    int? positionsCount,
    DateTime? startDate,
    DateTime? endDate,
    List<String>? skillIds,
    JobStatus? status,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<JobEntity>>> getJobs({
    String? search,
    int page = 1,
    int limit = 20,
  }) async =>
      const Right([]);

  @override
  Future<Either<Failure, JobEntity>> getJobById(String id) {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> deleteJob(String id) async {
    return const Right(null);
  }
}

UserEntity _makeUser({required bool isVerified}) => UserEntity(
      id: 'user-1',
      email: 'owner@example.com',
      firstName: 'Omar',
      lastName: 'Ali',
      role: Role.businessOwner,
      isVerified: isVerified,
      createdAt: DateTime(2026, 1, 1),
    );

JobEntity _makeJob() => JobEntity(
      id: 'job-1',
      title: 'Lead Barista',
      description: 'Make great coffee',
      location: 'Cairo',
      jobType: JobType.partTime,
      payMin: 3000,
      payMax: 5000,
      payPeriod: PayPeriod.month,
      positionsCount: 1,
      startDate: DateTime(2026, 12, 1),
      status: JobStatus.open,
      businessName: 'Cafe Nile',
      skills: const [
        SkillEntity(id: 'skill-uuid-1', name: 'Barista', category: 'Hospitality'),
      ],
      applicationsCount: 0,
      createdAt: DateTime(2026, 11, 1),
    );

Widget _buildTestApp({
  required AuthBloc authBloc,
  required JobsBloc jobsBloc,
  void Function(UserPath?, String?)? onDocUploadNavigated,
}) {
  final router = GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(
        path: '/home',
        builder: (context, state) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () => context.push(AppRoutes.postJob),
              child: const Text('Go Post Job'),
            ),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.postJob,
        builder: (context, state) => const PostJobScreen(),
      ),
      GoRoute(
        path: AppRoutes.completeProfileDetails,
        builder: (context, state) {
          onDocUploadNavigated?.call(
            state.extra as UserPath?,
            state.uri.queryParameters['step'],
          );
          return const Scaffold(body: Text('Doc Upload Screen'));
        },
      ),
    ],
  );

  return MultiBlocProvider(
    providers: [
      BlocProvider<AuthBloc>(create: (_) => authBloc),
      BlocProvider<JobsBloc>(create: (_) => jobsBloc),
    ],
    child: MaterialApp.router(
      theme: AppTheme.lightTheme,
      locale: const Locale('en'),
      supportedLocales: S.delegate.supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      routerConfig: router,
    ),
  );
}

Future<void> _openPostJobScreen(WidgetTester tester) async {
  await tester.tap(find.text('Go Post Job'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'shows verification warning banner when unverified and navigates to document upload',
    (tester) async {
      final authBloc = AuthBloc(_StubAuthRepository(_makeUser(isVerified: false)))
        ..add(const AuthCurrentUserRequested());
      final jobsBloc = JobsBloc(_StubJobRepository());
      UserPath? navigatedRole;
      String? navigatedStep;

      await tester.pumpWidget(
        _buildTestApp(
          authBloc: authBloc,
          jobsBloc: jobsBloc,
          onDocUploadNavigated: (role, step) {
            navigatedRole = role;
            navigatedStep = step;
          },
        ),
      );
      await tester.pumpAndSettle();
      await _openPostJobScreen(tester);

      expect(find.text('Account Verification Required'), findsOneWidget);
      expect(find.text('Upload Documents'), findsOneWidget);

      await tester.tap(find.text('Upload Documents'));
      await tester.pumpAndSettle();

      expect(find.text('Doc Upload Screen'), findsOneWidget);
      expect(navigatedRole, UserPath.jobSeeker);
      expect(navigatedStep, '1');
    },
  );

  testWidgets(
    'hides verification warning banner when user is verified',
    (tester) async {
      final authBloc = AuthBloc(_StubAuthRepository(_makeUser(isVerified: true)))
        ..add(const AuthCurrentUserRequested());
      final jobsBloc = JobsBloc(_StubJobRepository());

      await tester.pumpWidget(
        _buildTestApp(authBloc: authBloc, jobsBloc: jobsBloc),
      );
      await tester.pumpAndSettle();
      await _openPostJobScreen(tester);

      expect(find.text('Account Verification Required'), findsNothing);
    },
  );

  testWidgets(
    'shows shimmer while loading skills, retry on error, and FilterChips on success',
    (tester) async {
      final repo = _StubJobRepository();
      final completer = Completer<Either<Failure, List<SkillEntity>>>();
      repo.skillsCompleter = completer;

      final authBloc = AuthBloc(_StubAuthRepository(_makeUser(isVerified: true)))
        ..add(const AuthCurrentUserRequested());
      final jobsBloc = JobsBloc(repo);

      await tester.pumpWidget(
        _buildTestApp(authBloc: authBloc, jobsBloc: jobsBloc),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Go Post Job'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));

      expect(find.byType(Shimmer), findsOneWidget);

      // Fail skills fetch first
      completer.complete(const Left(NetworkFailure('Failed to load skills')));
      await tester.pumpAndSettle();

      expect(find.text('Retry'), findsOneWidget);

      // Now retry and succeed
      repo.skillsCompleter = null;
      await tester.ensureVisible(find.text('Retry'));
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(find.widgetWithText(FilterChip, 'Barista'), findsOneWidget);
      expect(find.widgetWithText(FilterChip, 'Cashier'), findsOneWidget);
    },
  );

  testWidgets(
    'validates title length, payMax >= payMin, and 0 skills selected inline',
    (tester) async {
      final authBloc = AuthBloc(_StubAuthRepository(_makeUser(isVerified: true)))
        ..add(const AuthCurrentUserRequested());
      final jobsBloc = JobsBloc(_StubJobRepository());

      await tester.pumpWidget(
        _buildTestApp(authBloc: authBloc, jobsBloc: jobsBloc),
      );
      await tester.pumpAndSettle();
      await _openPostJobScreen(tester);

      // Fill invalid values (short title, payMax < payMin, no skills)
      await tester.enterText(
        find.widgetWithText(TextFormField, 'e.g. Product Designer'),
        'ab',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'e.g. 5000'),
        '6000',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'e.g. 8000'),
        '4000',
      );

      final submitBtn = find.text('Post Job');
      await tester.ensureVisible(submitBtn);
      await tester.tap(submitBtn);
      await tester.pumpAndSettle();

      expect(
        find.text('Job title must be at least 3 characters'),
        findsOneWidget,
      );
      expect(find.text('Please select at least 1 skill'), findsOneWidget);
      expect(find.text('Must be ≥ Pay Min'), findsOneWidget);
    },
  );

  testWidgets(
    'shows 403 alert dialog when backend returns 403 Forbidden',
    (tester) async {
      final repo = _StubJobRepository()
        ..createJobResult = const Left(
          ServerFailure('User is not verified', statusCode: 403),
        );
      final authBloc = AuthBloc(_StubAuthRepository(_makeUser(isVerified: true)))
        ..add(const AuthCurrentUserRequested());
      final jobsBloc = JobsBloc(repo);

      await tester.pumpWidget(
        _buildTestApp(authBloc: authBloc, jobsBloc: jobsBloc),
      );
      await tester.pumpAndSettle();
      await _openPostJobScreen(tester);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'e.g. Product Designer'),
        'Lead Barista',
      );
      await tester.enterText(
        find.widgetWithText(
          TextFormField,
          'Describe the role, responsibilities, and requirements...',
        ),
        'Prepare drinks',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'e.g. Cairo or Remote'),
        'Cairo',
      );
      await tester.ensureVisible(find.widgetWithText(FilterChip, 'Barista'));
      await tester.tap(find.widgetWithText(FilterChip, 'Barista'));
      await tester.pump();

      await tester.enterText(
        find.widgetWithText(TextFormField, 'e.g. 5000'),
        '3000',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'e.g. 8000'),
        '5000',
      );

      await tester.ensureVisible(find.text('Post Job'));
      await tester.tap(find.text('Post Job'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Account Verification Required'), findsOneWidget);
    },
  );

  testWidgets(
    'shows FailureBottomSheet on 400 Bad Request',
    (tester) async {
      final repo = _StubJobRepository()
        ..createJobResult = const Left(
          ServerFailure('payMax must be >= payMin', statusCode: 400),
        );
      final authBloc = AuthBloc(_StubAuthRepository(_makeUser(isVerified: true)))
        ..add(const AuthCurrentUserRequested());
      final jobsBloc = JobsBloc(repo);

      await tester.pumpWidget(
        _buildTestApp(authBloc: authBloc, jobsBloc: jobsBloc),
      );
      await tester.pumpAndSettle();
      await _openPostJobScreen(tester);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'e.g. Product Designer'),
        'Lead Barista',
      );
      await tester.enterText(
        find.widgetWithText(
          TextFormField,
          'Describe the role, responsibilities, and requirements...',
        ),
        'Prepare drinks',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'e.g. Cairo or Remote'),
        'Cairo',
      );
      await tester.ensureVisible(find.widgetWithText(FilterChip, 'Barista'));
      await tester.tap(find.widgetWithText(FilterChip, 'Barista'));
      await tester.pump();

      await tester.enterText(
        find.widgetWithText(TextFormField, 'e.g. 5000'),
        '3000',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'e.g. 8000'),
        '5000',
      );

      await tester.ensureVisible(find.text('Post Job'));
      await tester.tap(find.text('Post Job'));
      await tester.pumpAndSettle();

      expect(find.text('payMax must be >= payMin'), findsOneWidget);
    },
  );

  testWidgets(
    'on 201 Created dispatches MyJobsFetched, shows SnackBar, and pops back',
    (tester) async {
      final repo = _StubJobRepository()..createJobResult = Right(_makeJob());
      final authBloc = AuthBloc(_StubAuthRepository(_makeUser(isVerified: true)))
        ..add(const AuthCurrentUserRequested());
      final jobsBloc = JobsBloc(repo);

      await tester.pumpWidget(
        _buildTestApp(authBloc: authBloc, jobsBloc: jobsBloc),
      );
      await tester.pumpAndSettle();
      await _openPostJobScreen(tester);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'e.g. Product Designer'),
        'Lead Barista',
      );
      await tester.enterText(
        find.widgetWithText(
          TextFormField,
          'Describe the role, responsibilities, and requirements...',
        ),
        'Prepare specialty coffee',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'e.g. Cairo or Remote'),
        'Cairo',
      );
      await tester.ensureVisible(find.widgetWithText(FilterChip, 'Barista'));
      await tester.tap(find.widgetWithText(FilterChip, 'Barista'));
      await tester.pump();

      await tester.enterText(
        find.widgetWithText(TextFormField, 'e.g. 5000'),
        '3000',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'e.g. 8000'),
        '5000',
      );

      await tester.ensureVisible(find.text('Post Job'));
      await tester.tap(find.text('Post Job'));
      await tester.pumpAndSettle();

      expect(repo.lastCreatedSkillIds, ['skill-uuid-1']);
      expect(repo.getMyJobsCalls, 1);
      expect(jobsBloc.state, isA<JobsLoaded>());
      expect(find.text('Go Post Job'), findsOneWidget);
      expect(find.text('Job posted successfully!'), findsOneWidget);
    },
  );
}
