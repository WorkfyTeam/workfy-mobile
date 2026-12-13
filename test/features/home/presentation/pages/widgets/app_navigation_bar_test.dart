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
import 'package:workbridge/core/widgets/app_navigation_bar.dart';
import 'package:workbridge/features/auth/domain/entities/user_entity.dart';
import 'package:workbridge/features/auth/domain/repositories/auth_repository.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/generated/l10n.dart';

class _StubAuthRepository implements AuthRepository {
  final UserEntity user;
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
  }) async => Right(user);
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
    Role role, {
    String? phoneNumber,
    String? address,
  }) async => Right(user);
  // @override
  // Future<Either<Failure, void>> checkEmail(String email) async => const Right(null);
}

Widget _buildTestApp(AuthBloc authBloc, GoRouter router) =>
    BlocProvider<AuthBloc>.value(
      value: authBloc,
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

void main() {
  testWidgets('highlights the destination matching the current route', (
    tester,
  ) async {
    final authRepo = _StubAuthRepository(
      UserEntity(
        id: '1',
        firstName: 'Test',
        lastName: 'User',
        email: 'test@example.com',
        role: Role.jobSeeker,
        isVerified: true,
        createdAt: DateTime(2026),
      ),
    );
    final authBloc = AuthBloc(authRepo);
    addTearDown(authBloc.close);

    final router = GoRouter(
      initialLocation: AppRoutes.saved,
      routes: [
        GoRoute(
          path: AppRoutes.home,
          builder: (context, state) =>
              const Scaffold(bottomNavigationBar: AppNavigationBar()),
        ),
        GoRoute(
          path: AppRoutes.saved,
          builder: (context, state) =>
              const Scaffold(bottomNavigationBar: AppNavigationBar()),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(_buildTestApp(authBloc, router));

    final savedIcon = tester.widget<Icon>(
      find.byIcon(Icons.bookmark_outline_rounded),
    );
    final homeIcon = tester.widget<Icon>(find.byIcon(Icons.home_rounded));
    expect(savedIcon.color, AppTheme.lightTheme.colorScheme.primary);
    expect(homeIcon.color, AppTheme.lightTheme.colorScheme.outline);
    expect(router.routeInformationProvider.value.uri.path, AppRoutes.saved);
  });

  testWidgets('routes to Home and keeps unavailable destinations disabled', (
    tester,
  ) async {
    final authRepo = _StubAuthRepository(
      UserEntity(
        id: '1',
        firstName: 'Test',
        lastName: 'User',
        email: 'test@example.com',
        role: Role.jobSeeker,
        isVerified: true,
        createdAt: DateTime(2026),
      ),
    );
    final authBloc = AuthBloc(authRepo);
    addTearDown(authBloc.close);

    final router = GoRouter(
      initialLocation: AppRoutes.saved,
      routes: [
        GoRoute(
          path: AppRoutes.home,
          builder: (context, state) =>
              const Scaffold(bottomNavigationBar: AppNavigationBar()),
        ),
        GoRoute(
          path: AppRoutes.saved,
          builder: (context, state) =>
              const Scaffold(bottomNavigationBar: AppNavigationBar()),
        ),
        GoRoute(
          path: AppRoutes.messages,
          builder: (context, state) =>
              const Scaffold(bottomNavigationBar: AppNavigationBar()),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(_buildTestApp(authBloc, router));
    await tester.tap(find.byKey(const ValueKey('app-navigation-/home')));
    await tester.pumpAndSettle();

    expect(router.routeInformationProvider.value.uri.path, AppRoutes.home);
    expect(
      tester.widget<Icon>(find.byIcon(Icons.home_rounded)).color,
      AppTheme.lightTheme.colorScheme.primary,
    );

    await tester.tap(find.byKey(const ValueKey('app-navigation-/messages')));
    await tester.pumpAndSettle();
    expect(router.routeInformationProvider.value.uri.path, AppRoutes.home);
  });
}
