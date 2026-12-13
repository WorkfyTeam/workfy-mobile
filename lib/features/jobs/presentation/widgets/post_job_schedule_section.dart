import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/core/widgets/section_title.dart';
import 'package:workbridge/generated/l10n.dart';

class PostJobScheduleSection extends StatelessWidget {
  final TextEditingController startDateController;
  final TextEditingController endDateController;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isSubmitting;
  final VoidCallback onPickStartDate;
  final VoidCallback onPickEndDate;
  final VoidCallback onClearEndDate;

  const PostJobScheduleSection({
    super.key,
    required this.startDateController,
    required this.endDateController,
    required this.startDate,
    required this.endDate,
    required this.isSubmitting,
    required this.onPickStartDate,
    required this.onPickEndDate,
    required this.onClearEndDate,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(title: l10n.scheduleSection),
        const SizedBox(height: 14),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AppTextField(
                label: l10n.startDateLabel,
                controller: startDateController,
                isRequired: true,
                readOnly: true,
                enabled: !isSubmitting,
                prefixIcon: const Icon(Icons.calendar_today_outlined),
                onTap: isSubmitting ? null : onPickStartDate,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return l10n.errorFieldIsEmpty;
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppTextField(
                label: l10n.endDateLabel,
                hint: l10n.selectDateHint,
                controller: endDateController,
                readOnly: true,
                enabled: !isSubmitting,
                prefixIcon: const Icon(Icons.event_outlined),
                suffixIcon: endDate != null && !isSubmitting
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded),
                        tooltip: l10n.clearEndDateTooltip,
                        onPressed: onClearEndDate,
                      )
                    : null,
                onTap: isSubmitting ? null : onPickEndDate,
                validator: (_) {
                  if (endDate != null &&
                      DateUtils.dateOnly(
                        endDate!,
                      ).isBefore(DateUtils.dateOnly(startDate))) {
                    return l10n.endDateBeforeStartError;
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
