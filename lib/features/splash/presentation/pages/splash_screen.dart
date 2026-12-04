import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/utils/app_assets.dart';
import 'package:workbridge/core/utils/secure_storage_service.dart';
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

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      final storage = sl<SecureStorageService>();
      final isFirstLaunch = await storage.isFirstLaunch();

      if (isFirstLaunch) {
        if (!mounted) return;
        setState(() => _showProgress = true);
        await _runFirstTimeSetup(storage);
      } else {
        await _runFastLaunch(storage);
      }
    } catch (_) {
      if (!mounted) return;
      _navigateNext(hasToken: false);
    }
  }

  /// Full Initialize for first app launch
  Future<void> _runFirstTimeSetup(SecureStorageService storage) async {
    // 1. Initialize Local Storage
    await Future.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    setState(() {
      _progress = 0.35;
      _loadingState = 2;
    });

    // 2. Validate Session
    final isLoggedIn = await storage.isLoggedIn();
    await Future.delayed(const Duration(milliseconds: 400));

    if (!mounted) return;
    setState(() {
      _progress = 0.75;
      _loadingState = 3;
    });

    // 3. Complete Initialization & Save State
    await storage.setFirstLaunchCompleted();
    if (!mounted) return;
    setState(() {
      _progress = 1.0;
      _loadingState = 4;
    });

    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    _navigateNext(hasToken: isLoggedIn);
  }

  /// Fast startup without loading bar (350ms)
  Future<void> _runFastLaunch(SecureStorageService storage) async {
    final results = await Future.wait([
      storage.isLoggedIn(),
      Future.delayed(const Duration(milliseconds: 350)),
    ]);

    if (!mounted) return;
    final isLoggedIn = results[0] as bool;
    _navigateNext(hasToken: isLoggedIn);
  }

  void _navigateNext({required bool hasToken}) {
    if (!mounted) return;
    if (hasToken) {
      context.go(AppRoutes.home);
    } else {
      context.go(AppRoutes.login);
    }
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
                    AppAssets.appIconDotNoBG,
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
