import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/confirm_action_dialog.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/features/repairs/presentation/widgets/homeowner/repair_status_badge.dart';
import 'package:workbridge/features/repairs/presentation/widgets/seeker/repair_homeowner_info_card.dart';
import 'package:workbridge/features/repairs/presentation/widgets/seeker/repair_key_info_grid.dart';
import 'package:workbridge/generated/l10n.dart';

class SeekerRepairDetailsScreen extends StatefulWidget {
  final String repairId;

  const SeekerRepairDetailsScreen({super.key, required this.repairId});

  @override
  State<SeekerRepairDetailsScreen> createState() =>
      _SeekerRepairDetailsScreenState();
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

  Future<void> _showVerificationDialog(BuildContext context) async {
    final l10n = S.of(context);
    final confirmed = await ConfirmActionDialog.show(
      context,
      title: l10n.verificationRequiredTitle,
      message: l10n.verificationRequiredBannerMessage,
      confirmLabel: l10n.uploadDocumentsAction,
    );
    if (confirmed && context.mounted) {
      context.push(AppRoutes.completeProfileDetails, extra: 'job_seeker');
    }
  }

  void _handleApply(RepairRequestEntity repair) {
    final authState = context.read<AuthBloc>().state;
    final isVerified =
        authState is AuthAuthenticated && authState.user.isVerified;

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

    return Scaffold(
      appBar: AppBar(title: Text(l10n.repairDetails)),
      body: BlocConsumer<RepairsBloc, RepairsState>(
        listener: (context, state) {
          if (state is RepairApplicationActionSuccess) {
            setState(() => _hasAppliedInSession = true);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          } else if (state is RepairsFailure) {
            final msg = state.failure.message.toLowerCase();
            if (msg.contains('403') || msg.contains('verif')) {
              _showVerificationDialog(context);
            } else if (msg.contains('409') || msg.contains('already applied')) {
              setState(() => _hasAppliedInSession = true);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.alreadyAppliedRepair)),
              );
            } else {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.failure.message)));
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
            final canApply =
                repair.status == RepairStatus.open && !_hasAppliedInSession;

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                            const SizedBox(width: 8),
                            RepairStatusBadge(status: repair.status),
                          ],
                        ),
                        const SizedBox(height: 16),
                        RepairHomeownerInfoCard(
                          repair: repair,
                          onTap: repair.homeownerId != null
                              ? () => context.push<void>(
                                  AppRoutes.userReviews,
                                  extra: {
                                    'userId': repair.homeownerId,
                                    'userName': repair.homeownerFirstName,
                                  },
                                )
                              : null,
                        ),
                        const SizedBox(height: 20),
                        RepairKeyInfoGrid(
                          repair: repair,
                          budgetText: budgetText,
                        ),
                        const SizedBox(height: 24),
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
                          onPressed: canApply
                              ? () => _handleApply(repair)
                              : null,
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
