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
import 'package:workbridge/core/utils/secure_storage_service.dart';
import 'package:workbridge/features/auth/domain/entities/user_entity.dart';
import 'package:workbridge/features/auth/domain/repositories/auth_repository.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/splash/presentation/pages/splash_screen.dart';
import 'package:workbridge/features/splash/presentation/widgets/loading_widget.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/injection_container.dart';

class _StubStorage extends Fake implements SecureStorageService {
  final bool firstLaunch;
  final bool hasToken;
  bool firstLaunchCompleted = false;

  _StubStorage({required this.firstLaunch, required this.hasToken});

  @override
  Future<bool> isFirstLaunch() async => firstLaunch;

  @override
  Future<bool> isLoggedIn() async => hasToken;

  @override
  Future<void> setFirstLaunchCompleted() async {
    firstLaunchCompleted = true;
  }
}

class _StubAuthRepository implements AuthRepository {
  final Completer<Either<Failure, UserEntity>>? currentUserCompleter;
  int currentUserCalls = 0;

  _StubAuthRepository({this.currentUserCompleter});

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() {
    currentUserCalls++;
    return currentUserCompleter?.future ??
        Future.value(Right<Failure, UserEntity>(_testUser));
  }

  @override
  Future<Either<Failure, bool>> isEmailExist(String email) =>
      throw UnimplementedError();

  @override
  Future<Either<Failure, UserEntity>> login(
    String email,
    String password, {
    bool rememberMe = false,
  }) => throw UnimplementedError();

  @override
  Future<Either<Failure, void>> logout() => throw UnimplementedError();

  @override
  Future<Either<Failure, void>> deleteAccount() => throw UnimplementedError();

  @override
  Future<Either<Failure, UserEntity>> register(
    String firstName,
    String lastName,
    String email,
    String password,
    Role role,
  ) => throw UnimplementedError();
}

final _testUser = UserEntity(
  id: 'user-1',
  firstName: 'Test',
  lastName: 'User',
  email: 'test@example.com',
  role: Role.jobSeeker,
  isVerified: true,
  createdAt: DateTime(2026),
);

Widget _buildTestApp(AuthBloc authBloc, GoRouter router) {
  return BlocProvider<AuthBloc>.value(
    value: authBloc,
    child: MaterialApp.router(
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

GoRouter _createRouter() => GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) =>
          const Scaffold(body: Text('Home destination')),
    ),
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) =>
          const Scaffold(body: Text('Login destination')),
    ),
  ],
);

void main() {
  setUp(() async {
    await sl.reset();
  });

  tearDown(() async {
    await sl.reset();
  });

  testWidgets('keeps progress hidden when startup completes quickly', (
    tester,
  ) async {
    sl.registerSingleton<SecureStorageService>(
      _StubStorage(firstLaunch: false, hasToken: false),
    );
    final repository = _StubAuthRepository();
    final authBloc = AuthBloc(repository);
    final router = _createRouter();
    addTearDown(router.dispose);
    addTearDown(authBloc.close);

    await tester.pumpWidget(_buildTestApp(authBloc, router));
    await tester.pumpAndSettle();

    expect(find.text('Login destination'), findsOneWidget);
    expect(find.byType(LoadingWidget), findsNothing);
    expect(repository.currentUserCalls, 0);
  });

  testWidgets('shows step progress while waiting for saved-account details', (
    tester,
  ) async {
    sl.registerSingleton<SecureStorageService>(
      _StubStorage(firstLaunch: false, hasToken: true),
    );
    final currentUserCompleter = Completer<Either<Failure, UserEntity>>();
    final repository = _StubAuthRepository(
      currentUserCompleter: currentUserCompleter,
    );
    final authBloc = AuthBloc(repository);
    final router = _createRouter();
    addTearDown(router.dispose);
    addTearDown(authBloc.close);

    await tester.pumpWidget(_buildTestApp(authBloc, router));
    await tester.pump();
    await tester.pump();

    expect(repository.currentUserCalls, 1);

    await tester.pump(const Duration(milliseconds: 301));
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.byType(LoadingWidget), findsOneWidget);
    expect(find.text('Checking credentials'), findsOneWidget);
    final progress = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );
    expect(progress.value, closeTo(0.5, 0.02));

    currentUserCompleter.complete(Right<Failure, UserEntity>(_testUser));
    await tester.pumpAndSettle();

    expect(find.text('Home destination'), findsOneWidget);
  });
}
