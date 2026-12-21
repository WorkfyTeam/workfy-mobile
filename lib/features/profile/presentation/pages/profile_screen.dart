import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/utils/secure_storage_service.dart';
import 'package:workbridge/core/widgets/app_navigation_bar.dart';
import 'package:workbridge/core/widgets/confirm_action_dialog.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/failure_bottom_sheet.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_event.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:workbridge/features/profile/presentation/bloc/profile_event.dart';
import 'package:workbridge/features/profile/presentation/bloc/profile_state.dart';
import 'package:workbridge/features/profile/presentation/widgets/app_preferences_card.dart';
import 'package:workbridge/features/profile/presentation/widgets/business_profile_details_card.dart';
import 'package:workbridge/features/profile/presentation/widgets/homeowner_profile_details_card.dart';
import 'package:workbridge/features/profile/presentation/widgets/profile_header_card.dart';
import 'package:workbridge/features/profile/presentation/widgets/seeker_profile_details_card.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/injection_container.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthBloc>().state;
    final role = authState is AuthAuthenticated
        ? authState.user.role
        : Role.jobSeeker;

    return BlocProvider<ProfileBloc>(
      create: (_) => sl<ProfileBloc>()..add(LoadProfileEvent(role: role)),
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  Future<void> _confirmDeleteAccount(BuildContext context) async {
    final l10n = S.of(context);
    final confirmed = await ConfirmActionDialog.show(
      context,
      title: l10n.deleteAccountConfirmTitle,
      message: l10n.deleteAccountConfirmMessage,
      confirmLabel: l10n.deleteAccount,
      isDestructive: true,
    );
    if (confirmed && context.mounted) {
      context.read<AuthBloc>().add(const AuthDeleteAccountRequested());
    }
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final l10n = S.of(context);
    final confirmed = await ConfirmActionDialog.show(
      context,
      title: l10n.logoutConfirmTitle,
      message: l10n.logoutConfirmMessage,
      confirmLabel: l10n.logout,
      isDestructive: true,
    );
    if (!confirmed || !context.mounted) return;
    await sl<SecureStorageService>().clearSession();
    if (context.mounted) {
      context.read<AuthBloc>().add(const AuthLogoutRequested());
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, authState) {
        if (authState is AuthUnauthenticated) {
          context.go(AppRoutes.login);
        } else if (authState is AuthFailure) {
          showFailureBottomSheet(context, authState.failure);
        }
      },
      builder: (context, authState) {
        final user = authState is AuthAuthenticated ? authState.user : null;
        final fullName = user != null
            ? '${user.firstName} ${user.lastName}'
            : l10n.user;
        final email = user?.email ?? '';
        final isVerified = user?.isVerified ?? false;
        final role = user?.role ?? Role.jobSeeker;
        final roleLabel = role.label(l10n);

        return Scaffold(
          body: SafeArea(
            child: Stack(
              children: [
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 60.0),
                    child: BlocBuilder<ProfileBloc, ProfileState>(
                      builder: (context, state) {
                        if (state is ProfileLoading ||
                            state is ProfileInitial) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (state is ProfileFailure) {
                          return CustomErrorWidget(
                            title: l10n.error,
                            message: state.failure.message,
                            onRetry: () => context.read<ProfileBloc>().add(
                              LoadProfileEvent(role: role),
                            ),
                          );
                        }

                        if (state is ProfileLoaded) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  16,
                                  16,
                                  8,
                                ),
                                child: Text(
                                  l10n.profile,
                                  style: textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: RefreshIndicator(
                                  onRefresh: () async {
                                    context.read<ProfileBloc>().add(
                                      LoadProfileEvent(role: role),
                                    );
                                  },
                                  child: ListView(
                                    padding: const EdgeInsets.all(16),
                                    children: [
                                      ProfileHeaderCard(
                                        fullName: fullName,
                                        email: email,
                                        roleLabel: roleLabel,
                                        isVerified: isVerified,
                                      ),
                                      const SizedBox(height: 24),
                                      Text(
                                        l10n.basicInformation,
                                        style: textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      if (role == Role.jobSeeker)
                                        SeekerProfileDetailsCard(
                                          seeker: state.seekerProfile,
                                        )
                                      else if (role == Role.homeowner)
                                        HomeownerProfileDetailsCard(
                                          user: user,
                                          fullName: fullName,
                                          isVerified: isVerified,
                                        )
                                      else
                                        BusinessProfileDetailsCard(
                                          business: state.businessProfile,
                                        ),
                                      const SizedBox(height: 24),
                                      Text(
                                        l10n.appPreferences,
                                        style: textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      const AppPreferencesCard(),
                                      const SizedBox(height: 24),
                                      _AccountActionTile(
                                        icon: Icons.delete_forever_rounded,
                                        label: l10n.deleteAccount,
                                        color: colors.error,
                                        borderColor: colors.outlineVariant,
                                        surfaceColor: colors.surface,
                                        onTap: () =>
                                            _confirmDeleteAccount(context),
                                      ),
                                      const SizedBox(height: 16),
                                      _AccountActionTile(
                                        icon: Icons.logout_rounded,
                                        label: l10n.logout,
                                        color: colors.error,
                                        borderColor: colors.outlineVariant,
                                        surfaceColor: colors.surface,
                                        onTap: () => _confirmLogout(context),
                                      ),
                                      const SizedBox(height: 32),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        }

                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ),
                const PositionedDirectional(
                  start: 0,
                  end: 0,
                  bottom: 0,
                  child: AppNavigationBar(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AccountActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color borderColor;
  final Color surfaceColor;
  final VoidCallback onTap;

  const _AccountActionTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.borderColor,
    required this.surfaceColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: borderColor.withAlpha(100)),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(
          label,
          style: TextStyle(color: color, fontWeight: FontWeight.bold),
        ),
        onTap: onTap,
      ),
    );
  }
}
