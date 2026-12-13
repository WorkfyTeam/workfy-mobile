import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/widgets/app_dropdown_form_field.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/core/widgets/field_label.dart';
import 'package:workbridge/core/widgets/positions_stepper_field.dart';
import 'package:workbridge/core/widgets/section_title.dart';
import 'package:workbridge/generated/l10n.dart';

class PostJobCompensationSection extends StatelessWidget {
  final TextEditingController payMinController;
  final TextEditingController payMaxController;
  final TextEditingController positionsController;
  final PayPeriod payPeriod;
  final int positionsCount;
  final bool isSubmitting;
  final ValueChanged<PayPeriod> onPayPeriodChanged;
  final ValueChanged<int> onUpdatePositionsCount;
  final ValueChanged<int> onPositionsTextChanged;

  const PostJobCompensationSection({
    super.key,
    required this.payMinController,
    required this.payMaxController,
    required this.positionsController,
    required this.payPeriod,
    required this.positionsCount,
    required this.isSubmitting,
    required this.onPayPeriodChanged,
    required this.onUpdatePositionsCount,
    required this.onPositionsTextChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(title: l10n.compensationAndPositionsSection),
        const SizedBox(height: 14),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AppTextField(
                label: l10n.payMinLabel,
                hint: l10n.payMinHint,
                controller: payMinController,
                isRequired: true,
                enabled: !isSubmitting,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: TextInputAction.next,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                ],
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return l10n.errorFieldIsEmpty;
                  }
                  final parsed = double.tryParse(val.trim());
                  if (parsed == null) return l10n.enterValidNumberError;
                  if (parsed < 0) return l10n.payNonNegativeError;
                  return null;
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppTextField(
                label: l10n.payMaxLabel,
                hint: l10n.payMaxHint,
                controller: payMaxController,
                isRequired: true,
                enabled: !isSubmitting,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: TextInputAction.next,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                ],
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return l10n.errorFieldIsEmpty;
                  }
                  final parsed = double.tryParse(val.trim());
                  if (parsed == null) return l10n.enterValidNumberError;
                  if (parsed < 0) return l10n.payNonNegativeError;
                  final minVal = double.tryParse(payMinController.text.trim());
                  if (minVal != null && parsed < minVal) {
                    return l10n.payMaxLessThanMinError;
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        FieldLabel(label: l10n.payPeriodLabel, isRequired: true),
        const SizedBox(height: 8),
        AppDropdownFormField<PayPeriod>(
          initialValue: payPeriod,
          enabled: !isSubmitting,
          items: PayPeriod.values.map((period) {
            return DropdownMenuItem<PayPeriod>(
              value: period,
              child: Text(period.label(l10n)),
            );
          }).toList(),
          onChanged: (val) {
            if (val != null) onPayPeriodChanged(val);
          },
        ),
        const SizedBox(height: 16),
        FieldLabel(label: l10n.positionsCountLabel, isRequired: true),
        const SizedBox(height: 8),
        PositionsStepperField(
          controller: positionsController,
          positionsCount: positionsCount,
          enabled: !isSubmitting,
          onDecrement: () => onUpdatePositionsCount(positionsCount - 1),
          onIncrement: () => onUpdatePositionsCount(positionsCount + 1),
          onChanged: (val) {
            final parsed = int.tryParse(val.trim());
            if (parsed != null) onPositionsTextChanged(parsed);
          },
          validator: (val) {
            final parsed = int.tryParse((val ?? '').trim());
            if (parsed == null || parsed < 1) {
              return l10n.positionsCountMinError;
            }
            return null;
          },
        ),
      ],
    );
  }
}
