import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/localization/locale_cubit.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/theme/theme_cubit.dart';
import 'package:workbridge/core/utils/app_assets.dart';
import 'package:workbridge/core/utils/secure_storage_service.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/failure_bottom_sheet.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_event.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/core/widgets/app_navigation_bar.dart';
import 'package:workbridge/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:workbridge/features/profile/presentation/bloc/profile_event.dart';
import 'package:workbridge/features/profile/presentation/bloc/profile_state.dart';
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

  void _showEditBioDialog(BuildContext context, String currentBio) {
    final l10n = S.of(context);
    final bioController = TextEditingController(text: currentBio);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 16,
            left: 16,
            right: 16,
            top: 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.editBio,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              AppTextField(
                controller: bioController,
                hint: l10n.jobDescriptionHint,
                maxLines: 4,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: AppButton.secondary(
                      text: l10n.cancel,
                      onPressed: () => Navigator.pop(sheetContext),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppButton(
                      text: l10n.save,
                      onPressed: () {
                        final newBio = bioController.text.trim();
                        context.read<ProfileBloc>().add(
                          UpdateSeekerBioEvent(newBio),
                        );
                        Navigator.pop(sheetContext);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  void _showThemeSelector(BuildContext context, ThemeMode currentMode) {
    final l10n = S.of(context);
    final textTheme = Theme.of(context).textTheme;

    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                l10n.theme,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            RadioGroup<ThemeMode>(
              groupValue: currentMode,
              onChanged: (mode) {
                if (mode != null) {
                  context.read<ThemeCubit>().setThemeMode(mode);
                  Navigator.pop(sheetContext);
                }
              },
              child: Column(
                children: [
                  RadioListTile<ThemeMode>(
                    title: Text(l10n.light),
                    value: ThemeMode.light,
                  ),
                  RadioListTile<ThemeMode>(
                    title: Text(l10n.dark),
                    value: ThemeMode.dark,
                  ),
                  RadioListTile<ThemeMode>(
                    title: Text(l10n.system),
                    value: ThemeMode.system,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _confirmDeleteAccount(BuildContext context) {
    final l10n = S.of(context);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteAccountConfirmTitle),
        content: Text(l10n.deleteAccountConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<AuthBloc>().add(const AuthDeleteAccountRequested());
            },
            child: Text(
              l10n.deleteAccount,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    final l10n = S.of(context);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.logoutConfirmTitle),
        content: Text(l10n.logoutConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              await sl<SecureStorageService>().clearSession();
              if (context.mounted) {
                context.read<AuthBloc>().add(AuthLogoutRequested());
                context.go(AppRoutes.login);
              }
            },
            child: Text(l10n.logout, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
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
        final roleLabel = role == Role.businessOwner
            ? l10n.businessOwner
            : (role == Role.homeowner ? 'Homeowner' : l10n.jobSeeker);

        return Scaffold(
          body: SafeArea(
            child: Stack(
              children: [
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 60.0),
                    child: BlocBuilder<ProfileBloc, ProfileState>(
                      builder: (context, state) {
                        if (state is ProfileLoading || state is ProfileInitial) {
                          return const Center(child: CircularProgressIndicator());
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
                          final seeker = state.seekerProfile;
                          final business = state.businessProfile;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                                child: Text(
                                  'My Profile',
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
                                      // Header Card
                                      Container(
                                        padding: const EdgeInsets.all(20),
                                        decoration: BoxDecoration(
                                          color: colors.surfaceContainerHighest
                                              .withAlpha(100),
                                          borderRadius: BorderRadius.circular(16),
                                          border: Border.all(
                                            color: colors.outlineVariant
                                                .withAlpha(100),
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            ClipRRect(
                                              borderRadius: BorderRadius.circular(
                                                50,
                                              ),
                                              child: Image.asset(
                                                AppAssets.defaultUserProfile,
                                                height: 70,
                                                width: 70,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            const SizedBox(width: 16),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          fullName,
                                                          style: textTheme
                                                              .titleLarge
                                                              ?.copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                        ),
                                                      ),
                                                      if (isVerified)
                                                        const Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                left: 4,
                                                              ),
                                                          child: Icon(
                                                            Icons
                                                                .verified_rounded,
                                                            color: Colors.blue,
                                                            size: 20,
                                                          ),
                                                        ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    email,
                                                    style: textTheme.bodyMedium
                                                        ?.copyWith(
                                                          color: colors.outline,
                                                        ),
                                                  ),
                                                  const SizedBox(height: 8),
                                                  Container(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 10,
                                                          vertical: 4,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color:
                                                          colors.primaryContainer,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            20,
                                                          ),
                                                    ),
                                                    child: Text(
                                                      roleLabel,
                                                      style: textTheme.labelSmall
                                                          ?.copyWith(
                                                            color: colors
                                                                .onPrimaryContainer,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 24),

                                      // Role-Specific Details Section
                                      Text(
                                        l10n.basicInformation,
                                        style: textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 12),

                                      if (role == Role.jobSeeker) ...[
                                        // Seeker Details
                                        Container(
                                          padding: const EdgeInsets.all(16),
                                          decoration: BoxDecoration(
                                            color: colors.surface,
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                            border: Border.all(
                                              color: colors.outlineVariant
                                                  .withAlpha(100),
                                            ),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    l10n.bio,
                                                    style: textTheme.titleSmall
                                                        ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                  ),
                                                  TextButton.icon(
                                                    onPressed: () =>
                                                        _showEditBioDialog(
                                                          context,
                                                          seeker?.bio ?? '',
                                                        ),
                                                    icon: const Icon(
                                                      Icons.edit_rounded,
                                                      size: 16,
                                                    ),
                                                    label: Text(l10n.editBio),
                                                    style: TextButton.styleFrom(
                                                      visualDensity:
                                                          VisualDensity.compact,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 6),
                                              Text(
                                                (seeker?.bio != null &&
                                                        seeker!.bio!.isNotEmpty)
                                                    ? seeker.bio!
                                                    : l10n.noBioAddedYet,
                                                style: textTheme.bodyMedium
                                                    ?.copyWith(
                                                      color:
                                                          (seeker?.bio != null &&
                                                              seeker!
                                                                  .bio!
                                                                  .isNotEmpty)
                                                          ? colors.onSurface
                                                          : colors.outline,
                                                      fontStyle:
                                                          (seeker?.bio != null &&
                                                              seeker!
                                                                  .bio!
                                                                  .isNotEmpty)
                                                          ? FontStyle.normal
                                                          : FontStyle.italic,
                                                    ),
                                              ),
                                              const Divider(height: 24),
                                              Row(
                                                children: [
                                                  Icon(
                                                    Icons.location_on_outlined,
                                                    size: 18,
                                                    color: colors.primary,
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Text(
                                                    seeker?.location ??
                                                        l10n.selectYourLocation,
                                                    style: textTheme.bodyMedium,
                                                  ),
                                                ],
                                              ),
                                              if (seeker?.jobPreferences !=
                                                      null &&
                                                  seeker!
                                                      .jobPreferences
                                                      .isNotEmpty) ...[
                                                const SizedBox(height: 16),
                                                Text(
                                                  l10n.jobPreferencesSkills,
                                                  style: textTheme.titleSmall
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                                const SizedBox(height: 8),
                                                Wrap(
                                                  spacing: 8,
                                                  runSpacing: 4,
                                                  children: seeker.jobPreferences
                                                      .map(
                                                        (pref) => Chip(
                                                          label: Text(
                                                            pref.name.replaceAll(
                                                              '_',
                                                              ' ',
                                                            ),
                                                          ),
                                                          backgroundColor: colors
                                                              .surfaceContainerHighest,
                                                        ),
                                                      )
                                                      .toList(),
                                                ),
                                              ],
                                              if (seeker?.skills != null &&
                                                  seeker!.skills.isNotEmpty) ...[
                                                const SizedBox(height: 16),
                                                Text(
                                                  l10n.requiredSkillsSection,
                                                  style: textTheme.titleSmall
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                                const SizedBox(height: 8),
                                                Wrap(
                                                  spacing: 8,
                                                  runSpacing: 4,
                                                  children: seeker.skills
                                                      .map(
                                                        (skill) => Chip(
                                                          label: Text(skill.name),
                                                          backgroundColor: colors
                                                              .primaryContainer
                                                              .withAlpha(150),
                                                          labelStyle: TextStyle(
                                                            color: colors
                                                                .onPrimaryContainer,
                                                          ),
                                                        ),
                                                      )
                                                      .toList(),
                                                ),
                                              ],
                                            ],
                                          ),
                                        ),
                                      ] else if (role == Role.homeowner) ...[
                                        // Homeowner Details
                                        Container(
                                          padding: const EdgeInsets.all(16),
                                          decoration: BoxDecoration(
                                            color: colors.surface,
                                            borderRadius: BorderRadius.circular(16),
                                            border: Border.all(
                                              color: colors.outlineVariant.withAlpha(100),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              ListTile(
                                                contentPadding: EdgeInsets.zero,
                                                leading: Icon(
                                                  Icons.star_rounded,
                                                  color: Colors.amber.shade700,
                                                ),
                                                title: const Text('My Ratings & Reviews'),
                                                subtitle: const Text('View your public homeowner reviews'),
                                                trailing: const Icon(Icons.chevron_right_rounded),
                                                onTap: user != null
                                                    ? () => context.push(
                                                          AppRoutes.userReviews,
                                                          extra: {
                                                            'userId': user.id,
                                                            'userName': fullName,
                                                          },
                                                        )
                                                    : null,
                                              ),
                                              const Divider(),
                                              ListTile(
                                                contentPadding: EdgeInsets.zero,
                                                leading: Icon(
                                                  Icons.verified_user_outlined,
                                                  color: colors.primary,
                                                ),
                                                title: Text(l10n.verificationRequiredTitle),
                                                subtitle: Text(
                                                  isVerified
                                                      ? 'Account Verified'
                                                      : 'Upload verification documents',
                                                ),
                                                trailing: const Icon(Icons.chevron_right_rounded),
                                                onTap: () => context.push(
                                                  AppRoutes.completeProfileDetails,
                                                  extra: 'homeowner',
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ] else ...[
                                        // Business Owner Details
                                        Container(
                                          padding: const EdgeInsets.all(16),
                                          decoration: BoxDecoration(
                                            color: colors.surface,
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                            border: Border.all(
                                              color: colors.outlineVariant
                                                  .withAlpha(100),
                                            ),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              ListTile(
                                                contentPadding: EdgeInsets.zero,
                                                leading: Icon(
                                                  Icons.business_rounded,
                                                  color: colors.primary,
                                                ),
                                                title: Text(
                                                  l10n.businessName,
                                                  style: textTheme.bodySmall
                                                      ?.copyWith(
                                                        color: colors.outline,
                                                      ),
                                                ),
                                                subtitle: Text(
                                                  business?.businessName ??
                                                      l10n.notSpecified,
                                                  style: textTheme.titleMedium
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                              ),
                                              const Divider(),
                                              ListTile(
                                                contentPadding: EdgeInsets.zero,
                                                leading: Icon(
                                                  Icons.category_outlined,
                                                  color: colors.primary,
                                                ),
                                                title: Text(
                                                  l10n.industry,
                                                  style: textTheme.bodySmall
                                                      ?.copyWith(
                                                        color: colors.outline,
                                                      ),
                                                ),
                                                subtitle: Text(
                                                  business?.industry ??
                                                      l10n.notSpecified,
                                                  style: textTheme.titleMedium
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                              ),
                                              const Divider(),
                                              ListTile(
                                                contentPadding: EdgeInsets.zero,
                                                leading: Icon(
                                                  Icons.location_on_outlined,
                                                  color: colors.primary,
                                                ),
                                                title: Text(
                                                  l10n.locationLabel,
                                                  style: textTheme.bodySmall
                                                      ?.copyWith(
                                                        color: colors.outline,
                                                      ),
                                                ),
                                                subtitle: Text(
                                                  business?.location ??
                                                      l10n.notSpecified,
                                                  style: textTheme.titleMedium
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                      const SizedBox(height: 24),

                                      // App Preferences & Account Section
                                      Text(
                                        l10n.appPreferences,
                                        style: textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: colors.surface,
                                          borderRadius: BorderRadius.circular(16),
                                          border: Border.all(
                                            color: colors.outlineVariant
                                                .withAlpha(100),
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            // Theme Selector ListTile
                                            BlocBuilder<ThemeCubit, ThemeMode>(
                                              builder: (context, themeMode) {
                                                String modeText = l10n.system;
                                                if (themeMode == ThemeMode.light) modeText = l10n.light;
                                                if (themeMode == ThemeMode.dark) modeText = l10n.dark;

                                                return ListTile(
                                                  leading: Icon(
                                                    themeMode == ThemeMode.dark
                                                        ? Icons.dark_mode_rounded
                                                        : themeMode ==
                                                              ThemeMode.light
                                                        ? Icons.light_mode_rounded
                                                        : Icons
                                                              .brightness_auto_rounded,
                                                    color: colors.primary,
                                                  ),
                                                  title: Text(l10n.theme),
                                                  subtitle: Text(modeText),
                                                  trailing: const Icon(
                                                    Icons.chevron_right_rounded,
                                                  ),
                                                  onTap: () => _showThemeSelector(
                                                    context,
                                                    themeMode,
                                                  ),
                                                );
                                              },
                                            ),
                                            const Divider(height: 1),
                                            // Language Section with Radio Buttons
                                            Padding(
                                              padding: const EdgeInsets.fromLTRB(
                                                16,
                                                12,
                                                16,
                                                4,
                                              ),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.language_rounded,
                                                    color: colors.primary,
                                                    size: 22,
                                                  ),
                                                  const SizedBox(width: 12),
                                                  Text(
                                                    l10n.language,
                                                    style: textTheme.titleSmall
                                                        ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            BlocBuilder<LocaleCubit, Locale>(
                                              builder: (context, locale) {
                                                final currentCode =
                                                    locale.languageCode;
                                                return RadioGroup<String>(
                                                  groupValue: currentCode,
                                                  onChanged: (code) {
                                                    if (code != null) {
                                                      context
                                                          .read<LocaleCubit>()
                                                          .changeLanguage(code);
                                                    }
                                                  },
                                                  child: Column(
                                                    children: [
                                                      RadioListTile<String>(
                                                        title: Text(l10n.english),
                                                        value: 'en',
                                                      ),
                                                      RadioListTile<String>(
                                                        title: Text(l10n.arabic),
                                                        value: 'ar',
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 24),

                                      // Account Section / Delete
                                      Container(
                                        decoration: BoxDecoration(
                                          color: colors.surface,
                                          borderRadius: BorderRadius.circular(16),
                                          border: Border.all(
                                            color: colors.outlineVariant
                                                .withAlpha(100),
                                          ),
                                        ),
                                        child: ListTile(
                                          leading: const Icon(
                                            Icons.delete_forever_rounded,
                                            color: Colors.red,
                                          ),
                                          title: Text(
                                            l10n.deleteAccount,
                                            style: const TextStyle(
                                              color: Colors.red,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          onTap: () =>
                                              _confirmDeleteAccount(context),
                                        ),
                                      ),
                                      const SizedBox(height: 24),

                                      // Account Section / Logout
                                      Container(
                                        decoration: BoxDecoration(
                                          color: colors.surface,
                                          borderRadius: BorderRadius.circular(16),
                                          border: Border.all(
                                            color: colors.outlineVariant
                                                .withAlpha(100),
                                          ),
                                        ),
                                        child: ListTile(
                                          leading: const Icon(
                                            Icons.logout_rounded,
                                            color: Colors.red,
                                          ),
                                          title: Text(
                                            l10n.logout,
                                            style: const TextStyle(
                                              color: Colors.red,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          onTap: () => _confirmLogout(context),
                                        ),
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
                const Positioned(
                  left: 0,
                  right: 0,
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
