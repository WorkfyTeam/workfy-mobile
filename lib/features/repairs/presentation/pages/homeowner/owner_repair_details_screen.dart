import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/features/repairs/presentation/widgets/homeowner/repair_status_badge.dart';
import 'package:workbridge/features/repairs/presentation/widgets/shared/repair_review_bottom_sheet.dart';
import 'package:workbridge/generated/l10n.dart';

class OwnerRepairDetailsScreen extends StatefulWidget {
  final RepairRequestEntity repair;

  const OwnerRepairDetailsScreen({super.key, required this.repair});

  @override
  State<OwnerRepairDetailsScreen> createState() =>
      _OwnerRepairDetailsScreenState();
}

class _OwnerRepairDetailsScreenState extends State<OwnerRepairDetailsScreen> {
  late RepairStatus _currentStatus;

  @override
  void initState() {
    super.initState();
    _currentStatus = widget.repair.status;
  }

  void _confirmComplete(BuildContext context) {
    final l10n = S.of(context);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.markAsCompletedQuestion),
        content: Text(l10n.markAsCompletedMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<RepairsBloc>().add(
                CompleteRepairEvent(widget.repair.id),
              );
            },
            child: Text(
              l10n.markAsCompleted,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final isOpen = _currentStatus == RepairStatus.open;
    final isAssigned = _currentStatus == RepairStatus.assigned;
    final isCompleted = _currentStatus == RepairStatus.completed;
    final canReviewWorker =
        (isCompleted || _currentStatus == RepairStatus.cancelled) &&
        widget.repair.assignedWorkerId != null;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.repairDetails)),
      body: BlocListener<RepairsBloc, RepairsState>(
        listener: (context, state) {
          if (state is RepairCompletedSuccess) {
            setState(() {
              _currentStatus = RepairStatus.completed;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.repairMarkedCompletedSuccess)),
            );
            context.read<RepairsBloc>().add(const LoadMyRepairsEvent());
          } else if (state is RepairUpdatedSuccess &&
              state.repair.id == widget.repair.id &&
              state.repair.status == RepairStatus.cancelled) {
            setState(() => _currentStatus = RepairStatus.cancelled);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.repairCancelledSuccess)),
            );
            context.read<RepairsBloc>().add(const LoadMyRepairsEvent());
          } else if (state is RepairsFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.failure.message)));
          }
        },
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.repair.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                RepairStatusBadge(status: _currentStatus),
              ],
            ),
            const SizedBox(height: 20),
            if (widget.repair.skillName != null)
              _row(l10n.skills, widget.repair.skillName!),
            _row(l10n.repairDescriptionLabel, widget.repair.description),
            _row(l10n.locationLabel, widget.repair.location),
            _row(
              l10n.budgetLabel,
              'EGP ${widget.repair.budgetMin.toStringAsFixed(0)} - ${widget.repair.budgetMax.toStringAsFixed(0)}',
            ),
            _row(
              l10n.applicationsCount(widget.repair.applicationsCount),
              '${widget.repair.applicationsCount}',
            ),
            _row(
              l10n.posted,
              widget.repair.createdAt.toLocal().toString().split('.').first,
            ),
            if (widget.repair.contactPhone != null)
              _row(l10n.contactPhoneLabel, widget.repair.contactPhone!),
            const SizedBox(height: 18),
            AppButton.secondary(
              text: l10n.viewApplicantsCount(widget.repair.applicationsCount),
              onPressed: () => context.push(
                AppRoutes.repairApplicants,
                extra: widget.repair,
              ),
            ),
            if (isAssigned) ...[
              const SizedBox(height: 12),
              AppButton(
                text: l10n.markAsCompleted,
                onPressed: () => _confirmComplete(context),
              ),
            ],
            if (isAssigned) ...[
              const SizedBox(height: 12),
              AppButton.secondary(
                text: l10n.cancelRepairRequest,
                onPressed: () => _cancel(context),
              ),
            ],
            if (canReviewWorker) ...[
              const SizedBox(height: 12),
              AppButton.secondary(
                text: l10n.reviewWorker,
                onPressed: () =>
                    RepairReviewBottomSheet.show(context, widget.repair.id),
              ),
            ],
            if (isOpen) ...[
              const SizedBox(height: 12),
              AppButton.primary(
                text: l10n.editRepairRequest,
                onPressed: () =>
                    context.push(AppRoutes.editRepair, extra: widget.repair),
              ),
              const SizedBox(height: 12),
              AppButton.secondary(
                text: l10n.cancelRepairRequest,
                onPressed: () => _cancel(context),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(value),
      ],
    ),
  );

  Future<void> _cancel(BuildContext context) async {
    final l10n = S.of(context);
    final yes = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l10n.cancelRequestConfirmTitle),
        content: Text(l10n.cancelRequestConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(l10n.keepRequest),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(l10n.cancelRepairRequest),
          ),
        ],
      ),
    );
    if (yes == true && context.mounted) {
      context.read<RepairsBloc>().add(CancelRepairEvent(widget.repair.id));
    }
  }
}
