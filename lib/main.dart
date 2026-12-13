import 'package:material_ui/material_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:workbridge/core/localization/locale_cubit.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/theme/app_theme.dart';
import 'package:workbridge/core/theme/app_colors.dart';
import 'package:workbridge/core/theme/theme_cubit.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/injection_container.dart' as di;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Ensure system status bar overlays remain visible
  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: SystemUiOverlay.values,
  );

  await Hive.initFlutter();
  await di.init();

  runApp(const WorkBridgeApp());
}

class WorkBridgeApp extends StatelessWidget {
  const WorkBridgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LocaleCubit>(create: (_) => di.sl<LocaleCubit>()),
        BlocProvider<ThemeCubit>(create: (_) => di.sl<ThemeCubit>()),
        BlocProvider<AuthBloc>(create: (_) => di.sl<AuthBloc>()),
        BlocProvider<JobsBloc>(create: (_) => di.sl<JobsBloc>()),
        BlocProvider<ApplicationsBloc>(
          create: (_) => di.sl<ApplicationsBloc>(),
        ),
        BlocProvider<RepairsBloc>(create: (_) => di.sl<RepairsBloc>()),
      ],
      child: const _WorkBridgeMaterialApp(),
    );
  }
}

class _WorkBridgeMaterialApp extends StatelessWidget {
  const _WorkBridgeMaterialApp();

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.watch<LocaleCubit>().state;
    final themeMode = context.watch<ThemeCubit>().state;

    return MaterialApp.router(
      title: 'WorkBridge',
      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,

      /// Later (At Production): Change to 'themeMode' to modify theme and match system
      themeMode: themeMode,

      locale: currentLocale,
      supportedLocales: S.delegate.supportedLocales,
      localizationsDelegates: [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],

      builder: (context, child) {
        final brightness = themeMode == ThemeMode.system
            ? MediaQuery.platformBrightnessOf(context)
            : themeMode == ThemeMode.dark
            ? Brightness.dark
            : Brightness.light;

        final isDark = brightness == Brightness.dark;

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: isDark
                ? AppColors.darkBackground
                : AppColors.lightSurfaceHighest,
            statusBarIconBrightness: isDark
                ? Brightness.light
                : Brightness.dark,
            statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
            systemStatusBarContrastEnforced: true,
            systemNavigationBarColor: isDark
                ? AppColors.darkBackground
                : AppColors.lightBackground,
            systemNavigationBarIconBrightness: isDark
                ? Brightness.light
                : Brightness.dark,
            systemNavigationBarContrastEnforced: false,
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },

      routerConfig: AppRouter.router,
    );
  }
}
