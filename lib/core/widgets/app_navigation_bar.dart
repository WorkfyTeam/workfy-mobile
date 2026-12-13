import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/generated/l10n.dart';

class AppNavigationBar extends StatelessWidget {
  const AppNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final currentPath = GoRouterState.of(context).uri.path;
    final authState = context.watch<AuthBloc>().state;
    final isHomeowner =
        authState is AuthAuthenticated && authState.user.role == Role.homeowner;

    final destinations = [
      _NavigationDestination(
        path: AppRoutes.home,
        icon: Icons.home_rounded,
        label: l10n.home,
        enabled: true,
      ),
      _NavigationDestination(
        path: AppRoutes.saved,
        icon: Icons.bookmark_outline_rounded,
        label: l10n.saved,
      ),
      _NavigationDestination(
        path: AppRoutes.applications,
        icon: isHomeowner
            ? Icons.home_repair_service_rounded
            : Icons.feed_outlined,
        label: isHomeowner ? l10n.myServices : l10n.applications,
        enabled: true,
      ),
      _NavigationDestination(
        path: AppRoutes.messages,
        icon: Icons.message_outlined,
        label: l10n.messages,
      ),
      _NavigationDestination(
        path: AppRoutes.profile,
        icon: Icons.person_outline_rounded,
        label: l10n.profile,
        enabled: true,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
      child: Container(
        height: 75,
        decoration: BoxDecoration(
          color: colors.surface,
          boxShadow: [
            BoxShadow(
              color: colors.shadow.withAlpha(20),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
          borderRadius: const BorderRadius.all(Radius.circular(100)),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(100)),
          child: Material(
            color: Colors.transparent,
            child: Row(
              children: [
                for (final destination in destinations)
                  Expanded(
                    child: Semantics(
                      button: true,
                      enabled: destination.enabled,
                      selected: currentPath == destination.path,
                      label: destination.label,
                      child: InkWell(
                        key: ValueKey<String>(
                          'app-navigation-${destination.path}',
                        ),
                        onTap: destination.enabled
                            ? () => context.go(destination.path)
                            : null,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(100),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              destination.icon,
                              color: currentPath == destination.path
                                  ? colors.primary
                                  : destination.enabled
                                  ? colors.outline
                                  : colors.outline.withAlpha(120),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              destination.label,
                              style: textTheme.bodySmall?.copyWith(
                                color: currentPath == destination.path
                                    ? colors.primary
                                    : destination.enabled
                                    ? colors.outline
                                    : colors.outline.withAlpha(120),
                              ),
                            ),
                          ],
                        ),
                      ),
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

class _NavigationDestination {
  final String path;
  final IconData icon;
  final String label;
  final bool enabled;

  const _NavigationDestination({
    required this.path,
    required this.icon,
    required this.label,
    this.enabled = false,
  });
}
