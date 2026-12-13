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
  State<OwnerRepairDetailsScreen> createState() => _OwnerRepairDetailsScreenState();
}

class _OwnerRepairDetailsScreenState extends State<OwnerRepairDetailsScreen> {
  late RepairStatus _currentStatus;

  @override
  void initState() {
    super.initState();
    _currentStatus = widget.repair.status;
  }

  void _confirmComplete(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Mark as Completed?'),
        content: const Text(
          'Are you sure you want to mark this repair request as completed? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<RepairsBloc>().add(
                    CompleteRepairEvent(widget.repair.id),
                  );
            },
            child: const Text(
              'Complete',
              style: TextStyle(fontWeight: FontWeight.bold),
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

    return Scaffold(
      appBar: AppBar(title: Text(l10n.repairDetails)),
      body: BlocListener<RepairsBloc, RepairsState>(
        listener: (context, state) {
          if (state is RepairCompletedSuccess) {
            setState(() {
              _currentStatus = RepairStatus.completed;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Repair marked as completed!')),
            );
            context.read<RepairsBloc>().add(const LoadMyRepairsEvent());
          } else if (state is RepairsFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.failure.message)),
            );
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
            if (widget.repair.skillName != null) _row('Skill', widget.repair.skillName!),
            _row('Description', widget.repair.description),
            _row('Location', widget.repair.location),
            _row(
              'Budget',
              'EGP ${widget.repair.budgetMin.toStringAsFixed(0)} - ${widget.repair.budgetMax.toStringAsFixed(0)}',
            ),
            _row('Applications', '${widget.repair.applicationsCount}'),
            _row(
              'Created',
              widget.repair.createdAt.toLocal().toString().split('.').first,
            ),
            if (widget.repair.contactPhone != null)
              _row('Contact Phone', widget.repair.contactPhone!),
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
                text: 'Mark as Completed',
                onPressed: () => _confirmComplete(context),
              ),
            ],
            if (isCompleted) ...[
              const SizedBox(height: 12),
              AppButton.secondary(
                text: 'Review Worker',
                onPressed: () => RepairReviewBottomSheet.show(context, widget.repair.id),
              ),
            ],
            if (isOpen) ...[
              const SizedBox(height: 12),
              AppButton.primary(
                text: l10n.editRepairRequest,
                onPressed: () => context.push(
                  AppRoutes.editRepair,
                  extra: widget.repair,
                ),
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
    final yes = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Cancel request?'),
        content: const Text('This request cannot be reopened.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Keep'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Cancel request'),
          ),
        ],
      ),
    );
    if (yes == true && context.mounted) {
      context.read<RepairsBloc>().add(CancelRepairEvent(widget.repair.id));
      context.pop();
    }
  }
}
