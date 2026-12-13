import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/theme/theme_extension.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/generated/l10n.dart';

class SeekerRepairDetailsScreen extends StatefulWidget {
  final String repairId;

  const SeekerRepairDetailsScreen({super.key, required this.repairId});

  @override
  State<SeekerRepairDetailsScreen> createState() => _SeekerRepairDetailsScreenState();
}

class _SeekerRepairDetailsScreenState extends State<SeekerRepairDetailsScreen> {
  bool _hasAppliedInSession = false;

  @override
  void initState() {
    super.initState();
    _loadDetails();
  }

  void _loadDetails() {
    context.read<RepairsBloc>().add(LoadRepairDetailsEvent(widget.repairId));
  }

  void _showVerificationDialog(BuildContext context) {
    final l10n = S.of(context);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.verificationRequiredTitle),
        content: Text(l10n.verificationRequiredBannerMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.push(AppRoutes.completeProfileDetails, extra: 'job_seeker');
            },
            child: Text(l10n.uploadDocumentsAction),
          ),
        ],
      ),
    );
  }

  void _handleApply(RepairRequestEntity repair) {
    final authState = context.read<AuthBloc>().state;
    final isVerified = authState is AuthAuthenticated && authState.user.isVerified;

    if (!isVerified) {
      _showVerificationDialog(context);
      return;
    }

    context.read<RepairsBloc>().add(ApplyToRepairEvent(repair.id));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = theme.extension<WorkBridgeThemeExtension>()!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.repairDetails),
      ),
      body: BlocConsumer<RepairsBloc, RepairsState>(
        listener: (context, state) {
          if (state is RepairApplicationActionSuccess) {
            setState(() {
              _hasAppliedInSession = true;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          } else if (state is RepairsFailure) {
            final msg = state.failure.message.toLowerCase();
            if (msg.contains('403') || msg.contains('verif')) {
              _showVerificationDialog(context);
            } else if (msg.contains('409') || msg.contains('already applied')) {
              setState(() {
                _hasAppliedInSession = true;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.alreadyAppliedRepair)),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.failure.message)),
              );
            }
          }
        },
        builder: (context, state) {
          if (state is RepairsLoading) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Shimmer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShimmerBox(width: 200, height: 24),
                    SizedBox(height: 12),
                    ShimmerBox(width: 140, height: 16),
                    SizedBox(height: 16),
                    ShimmerBox(width: double.infinity, height: 100),
                  ],
                ),
              ),
            );
          }

          if (state is RepairsFailure) {
            final isNetwork = state.failure is NetworkFailure;
            return isNetwork
                ? CustomErrorWidget.network(
                    title: l10n.errorCouldNotConnect,
                    message: state.failure.message,
                    onRetry: _loadDetails,
                  )
                : CustomErrorWidget(
                    title: l10n.error,
                    message: state.failure.message,
                    onRetry: _loadDetails,
                  );
          }

          if (state is RepairDetailsLoaded) {
            final repair = state.repair;
            final budgetText = repair.budgetMin == repair.budgetMax
                ? '${repair.budgetMin.toStringAsFixed(0)} EGP'
                : '${repair.budgetMin.toStringAsFixed(0)} - ${repair.budgetMax.toStringAsFixed(0)} EGP';
            final canApply = repair.status == RepairStatus.open && !_hasAppliedInSession;

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Status & Title
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                repair.title,
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: palette.matchBackground,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                repair.status.name.toUpperCase(),
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: palette.matchForeground,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Homeowner Public Info Card (NO contactPhone, tappable for reviews)
                        InkWell(
                          onTap: repair.homeownerId != null
                              ? () => context.push<void>(
                                    AppRoutes.userReviews,
                                    extra: {
                                      'userId': repair.homeownerId,
                                      'userName': repair.homeownerFirstName,
                                    },
                                  )
                              : null,
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: colors.surfaceContainerHighest.withAlpha(100),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: colors.outlineVariant.withAlpha(100),
                              ),
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 22,
                                  backgroundColor: colors.primaryContainer,
                                  child: Icon(
                                    Icons.person_outline_rounded,
                                    color: colors.onPrimaryContainer,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        repair.homeownerFirstName ?? l10n.user,
                                        style: theme.textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      if (repair.homeownerAverageScore != null) ...[
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.star_rounded,
                                              size: 16,
                                              color: Colors.amber.shade700,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              repair.homeownerAverageScore!.toStringAsFixed(1),
                                              style: theme.textTheme.bodyMedium?.copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              " (${repair.homeownerReviewCount})",
                                              style: theme.textTheme.bodySmall?.copyWith(
                                                color: colors.outline,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ] else ...[
                                        Text(
                                          l10n.newLabel,
                                          style: theme.textTheme.bodySmall?.copyWith(
                                            color: colors.outline,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  size: 20,
                                  color: colors.outline,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Key Info Grid (Location, Skill, Budget)
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: colors.surface,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: colors.outlineVariant.withAlpha(100),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.location_on_outlined,
                                          size: 18,
                                          color: colors.primary,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          l10n.locationLabel,
                                          style: theme.textTheme.bodySmall?.copyWith(
                                            color: colors.outline,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      repair.location,
                                      style: theme.textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: colors.surface,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: colors.outlineVariant.withAlpha(100),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.payments_outlined,
                                          size: 18,
                                          color: colors.primary,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          l10n.compensationAndPositionsSection,
                                          style: theme.textTheme.bodySmall?.copyWith(
                                            color: colors.outline,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      budgetText,
                                      style: theme.textTheme.titleSmall?.copyWith(
                                        color: colors.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (repair.skillName != null &&
                            repair.skillName!.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: colors.surface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: colors.outlineVariant.withAlpha(100),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.build_outlined,
                                  size: 18,
                                  color: colors.primary,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "${l10n.mainSkill}: ${repair.skillName}",
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 24),

                        // Full Description
                        Text(
                          l10n.jobDescription,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          repair.description,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Sticky Bottom Apply CTA
                if (repair.status == RepairStatus.open)
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: AppButton(
                          text: _hasAppliedInSession
                              ? l10n.statusApplied
                              : l10n.applyForRepairAction,
                          onPressed: canApply ? () => _handleApply(repair) : null,
                        ),
                      ),
                    ),
                  ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
