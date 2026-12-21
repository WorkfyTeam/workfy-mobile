import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/theme/theme_extension.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_application_entity.dart';
import 'package:workbridge/features/repairs/presentation/widgets/seeker/repair_application_status_badge.dart';
import 'package:workbridge/features/repairs/presentation/widgets/shared/repair_review_bottom_sheet.dart';
import 'package:workbridge/generated/l10n.dart';

class SeekerRepairApplicationCard extends StatelessWidget {
  final RepairApplicationEntity application;
  final VoidCallback? onWithdraw;
  final VoidCallback? onComplete;
  final VoidCallback? onTap;

  const SeekerRepairApplicationCard({
    super.key,
    required this.application,
    this.onWithdraw,
    this.onComplete,
    this.onTap,
  });

  void _confirmWithdraw(BuildContext context) {
    final l10n = S.of(context);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          application.status == RepairApplicationStatus.accepted
              ? l10n.withdrawAcceptedServiceTitle
              : l10n.withdrawRepairApplicationConfirmTitle,
        ),
        content: Text(
          application.status == RepairApplicationStatus.accepted
              ? l10n.withdrawAcceptedServiceMessage
              : l10n.withdrawRepairApplicationConfirmMessage,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              onWithdraw?.call();
            },
            child: Text(
              l10n.withdrawApplication,
              style: const TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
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
              onComplete?.call();
            },
            child: Text(l10n.markAsCompleted),
          ),
        ],
      ),
    );
  }

  Future<void> _makePhoneCall(String phone) async {
    final uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void _copyToClipboard(BuildContext context, String phone) {
    final l10n = S.of(context);
    Clipboard.setData(ClipboardData(text: phone));
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.phoneCopied)));
  }

  String _formatDate(DateTime date, String locale) =>
      DateFormat.yMMMd(locale).format(date);

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = theme.extension<WorkBridgeThemeExtension>()!;

    final request = application.request;
    final title = request?.title ?? l10n.repairDetails;
    final location = request?.location ?? '';
    final budgetText = request != null
        ? (request.budgetMin == request.budgetMax
              ? '${request.budgetMin.toStringAsFixed(0)} EGP'
              : '${request.budgetMin.toStringAsFixed(0)} - ${request.budgetMax.toStringAsFixed(0)} EGP')
        : '';

    final contactPhone = request?.contactPhone;
    final isAccepted = application.status == RepairApplicationStatus.accepted;
    final showContactPhone =
        isAccepted && contactPhone != null && contactPhone.isNotEmpty;
    final isCompleted = isAccepted && request?.status == RepairStatus.completed;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant.withAlpha(120)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${l10n.posted}: ${_formatDate(application.appliedAt, l10n.localeName)}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.outline,
                        ),
                      ),
                    ],
                  ),
                ),
                RepairApplicationStatusBadge(status: application.status),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: colors.outline,
                ),
                const SizedBox(width: 4),
                Text(location, style: theme.textTheme.bodySmall),
                if (budgetText.isNotEmpty) ...[
                  const SizedBox(width: 12),
                  Icon(
                    Icons.payments_outlined,
                    size: 16,
                    color: colors.primary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    budgetText,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ],
            ),

            // Strict Contact Phone Section (ONLY when status == accepted)
            if (showContactPhone) ...[
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: palette.successBackground.withAlpha(80),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: palette.successForeground.withAlpha(100),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.phone_in_talk_rounded,
                      color: palette.successForeground,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.contactInformation,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: palette.successForeground,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            contactPhone,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: colors.onSurface,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => _copyToClipboard(context, contactPhone),
                      icon: const Icon(Icons.copy_rounded, size: 18),
                      tooltip: l10n.copyPhone,
                    ),
                    IconButton(
                      onPressed: () => _makePhoneCall(contactPhone),
                      icon: Icon(
                        Icons.call_rounded,
                        color: palette.successForeground,
                        size: 20,
                      ),
                      tooltip: l10n.callHomeowner,
                    ),
                  ],
                ),
              ),
            ],

            // Phase 5: Review Homeowner button when repair is completed
            if (isCompleted) ...[
              const SizedBox(height: 12),
              Divider(height: 1, color: colors.outlineVariant.withAlpha(80)),
              const SizedBox(height: 8),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton.icon(
                  onPressed: () {
                    if (request != null) {
                      RepairReviewBottomSheet.show(context, request.id);
                    }
                  },
                  icon: const Icon(Icons.rate_review_outlined, size: 18),
                  label: Text(
                    l10n.reviewHomeowner,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],

            // Actions available to the assigned worker.
            if (isAccepted && request?.status == RepairStatus.assigned) ...[
              const SizedBox(height: 12),
              Divider(height: 1, color: colors.outlineVariant.withAlpha(80)),
              const SizedBox(height: 8),
              Wrap(
                alignment: WrapAlignment.end,
                spacing: 8,
                children: [
                  TextButton.icon(
                    onPressed: () => _confirmWithdraw(context),
                    icon: const Icon(
                      Icons.cancel_outlined,
                      size: 16,
                      color: Colors.red,
                    ),
                    label: Text(
                      l10n.withdrawApplication,
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => _confirmComplete(context),
                    icon: const Icon(Icons.check_circle_outline, size: 18),
                    label: Text(
                      l10n.markAsCompleted,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],

            if (application.status == RepairApplicationStatus.applied) ...[
              const SizedBox(height: 12),
              Divider(height: 1, color: colors.outlineVariant.withAlpha(80)),
              const SizedBox(height: 8),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton.icon(
                  onPressed: () => _confirmWithdraw(context),
                  icon: const Icon(
                    Icons.cancel_outlined,
                    size: 16,
                    color: Colors.red,
                  ),
                  label: Text(
                    l10n.withdrawApplication,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
