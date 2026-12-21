import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/utils/app_assets.dart';
import 'package:workbridge/core/utils/secure_storage_service.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_event.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/splash/presentation/widgets/loading_widget.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/injection_container.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _progress = 0.0;
  int _loadingState = 1;
  bool _showProgress = false;
  bool _startupComplete = false;
  Timer? _progressVisibilityTimer;

  @override
  void initState() {
    super.initState();
    _progressVisibilityTimer = Timer(const Duration(milliseconds: 300), () {
      if (!mounted || _startupComplete) return;
      setState(() => _showProgress = true);
    });
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      final storage = sl<SecureStorageService>();
      final isFirstLaunch = await storage.isFirstLaunch();
      final hasToken = await storage.isLoggedIn();
      final totalSteps = 1 + (isFirstLaunch ? 1 : 0) + (hasToken ? 1 : 0);
      var completedSteps = 1;

      _updateProgress(completedSteps / totalSteps, 2);

      if (isFirstLaunch) {
        completedSteps++;
        _updateProgress(completedSteps / totalSteps, 2);
      }

      var isAuthenticated = false;
      if (hasToken) {
        _updateProgress(completedSteps / totalSteps, 3);
        isAuthenticated = await _requestCurrentUser();
        completedSteps++;
        _updateProgress(completedSteps / totalSteps, 3);
      }

      _navigateNext(
        isFirstLaunch: isFirstLaunch,
        isAuthenticated: isAuthenticated,
      );
    } catch (_) {
      _progressVisibilityTimer?.cancel();
      if (!mounted) return;
      context.go(AppRoutes.login);
    }
  }

  Future<bool> _requestCurrentUser() async {
    final authBloc = context.read<AuthBloc>();
    final result = authBloc.stream.firstWhere(
      (state) => state is AuthAuthenticated || state is AuthFailure,
    );
    authBloc.add(const AuthCurrentUserRequested());
    final state = await result;
    return state is AuthAuthenticated;
  }

  void _updateProgress(double progress, int loadingState) {
    if (!mounted) return;
    setState(() {
      _progress = progress;
      _loadingState = loadingState;
    });
  }

  void _navigateNext({
    required bool isFirstLaunch,
    required bool isAuthenticated,
  }) {
    _progressVisibilityTimer?.cancel();
    if (!mounted) return;
    setState(() {
      _startupComplete = true;
      _progress = 1.0;
      _loadingState = 4;
    });

    if (isFirstLaunch) {
      context.go(AppRoutes.introduction);
    } else {
      context.go(isAuthenticated ? AppRoutes.home : AppRoutes.login);
    }
  }

  @override
  void dispose() {
    _progressVisibilityTimer?.cancel();
    super.dispose();
  }

  String _getLoadingLabel(S l10n) {
    switch (_loadingState) {
      case 1:
        return l10n.splashLoadingState1;
      case 2:
        return l10n.splashLoadingState2;
      case 3:
        return l10n.splashLoadingState3;
      case 4:
        return l10n.splashLoadingState4;
      default:
        return l10n.splashLoadingStateDefault;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Spacer(flex: 2),
                Center(
                  child: Image.asset(
                    Theme.of(context).brightness == Brightness.light
                        ? AppAssets.appIconDotNoBG
                        : AppAssets.appIconWhiteDotNoBG,
                    height: 172,
                    width: 172,
                    fit: BoxFit.contain,
                    alignment: Alignment.center,
                    semanticLabel: l10n.appName,
                  ),
                ),
                const Spacer(flex: 2),
                SizedBox(
                  height: 48,
                  child: AnimatedOpacity(
                    opacity: _showProgress ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 250),
                    child: _showProgress
                        ? LoadingWidget(
                            loadingState: _progress,
                            loadingLabel: _getLoadingLabel(l10n),
                          )
                        : const SizedBox.shrink(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
