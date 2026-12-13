import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/theme/theme_extension.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_application_entity.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/features/repairs/presentation/widgets/seeker/repair_application_status_badge.dart';
import 'package:workbridge/generated/l10n.dart';

class RepairApplicantDetailsScreen extends StatefulWidget {
  final RepairRequestEntity repair;
  final RepairApplicationEntity applicant;

  const RepairApplicantDetailsScreen({
    super.key,
    required this.repair,
    required this.applicant,
  });

  @override
  State<RepairApplicantDetailsScreen> createState() => _RepairApplicantDetailsScreenState();
}

class _RepairApplicantDetailsScreenState extends State<RepairApplicantDetailsScreen> {
  late RepairApplicationStatus _currentStatus;

  @override
  void initState() {
    super.initState();
    _currentStatus = widget.applicant.status;
  }

  void _confirmAccept(BuildContext context) {
    final l10n = S.of(context);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.acceptApplicantConfirmTitle),
        content: Text(
          "${l10n.acceptApplicantConfirmMessage}\n\nAccepting this worker will assign the repair request to them and automatically reject other applicants.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<RepairsBloc>().add(
                    AcceptRepairApplicationEvent(widget.applicant.id),
                  );
            },
            child: Text(
              l10n.accept,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmReject(BuildContext context) {
    final l10n = S.of(context);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.rejectApplicantConfirmTitle),
        content: Text(l10n.rejectApplicantConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<RepairsBloc>().add(
                    RejectRepairApplicationEvent(widget.applicant.id),
                  );
            },
            child: Text(
              l10n.reject,
              style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = theme.extension<WorkBridgeThemeExtension>()!;

    final worker = widget.applicant.worker;
    final fullName = worker != null ? worker.fullName : l10n.user;
    final location = worker?.location;
    final bio = worker?.bio;
    final skills = worker?.skills ?? [];
    final averageScore = worker?.averageScore;
    final reviewCount = worker?.reviewCount ?? 0;

    final canTakeAction = _currentStatus == RepairApplicationStatus.applied &&
        widget.repair.status == RepairStatus.open;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.applicantProfile),
      ),
      body: BlocListener<RepairsBloc, RepairsState>(
        listener: (context, state) {
          if (state is RepairApplicationActionSuccess) {
            setState(() {
              _currentStatus = state.application.status;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          } else if (state is RepairsFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.failure.message)),
            );
          }
        },
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header Profile Info Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest.withAlpha(100),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: colors.outlineVariant.withAlpha(100),
                        ),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: colors.primaryContainer,
                            child: Icon(
                              Icons.person_outline_rounded,
                              size: 32,
                              color: colors.onPrimaryContainer,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        fullName,
                                        style: theme.textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    RepairApplicationStatusBadge(status: _currentStatus),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                if (location != null && location.isNotEmpty)
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.location_on_outlined,
                                        size: 16,
                                        color: colors.outline,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        location,
                                        style: theme.textTheme.bodyMedium?.copyWith(
                                          color: colors.outline,
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Tappable Rating Summary Card (Navigates to UserReviewsScreen)
                    InkWell(
                      onTap: worker != null
                          ? () => context.push<void>(
                                AppRoutes.userReviews,
                                extra: {
                                  'userId': worker.id,
                                  'userName': worker.fullName,
                                },
                              )
                          : null,
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: colors.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: colors.outlineVariant.withAlpha(120),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.star_rounded,
                                  size: 28,
                                  color: Colors.amber.shade700,
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      averageScore != null
                                          ? averageScore.toStringAsFixed(1)
                                          : l10n.newLabel,
                                      style: theme.textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "$reviewCount Reviews",
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: colors.outline,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  "View Reviews",
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: colors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  size: 20,
                                  color: colors.primary,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Bio Section
                    if (bio != null && bio.isNotEmpty) ...[
                      Text(
                        l10n.bio,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: colors.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: colors.outlineVariant.withAlpha(100),
                          ),
                        ),
                        child: Text(
                          bio,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            height: 1.4,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],

                    // Skills Section
                    if (skills.isNotEmpty) ...[
                      Text(
                        l10n.requiredSkillsSection,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: skills.map((skill) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: palette.tagBackground,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              skill.name,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: palette.tagForeground,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // Accept & Reject Sticky Action Bar
            if (canTakeAction)
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: AppButton.secondary(
                          text: l10n.reject,
                          onPressed: () => _confirmReject(context),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppButton(
                          text: l10n.accept,
                          onPressed: () => _confirmAccept(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
