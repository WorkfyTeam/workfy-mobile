import 'dart:ui';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/theme/app_colors.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/generated/l10n.dart';

class SkillsAndPreferences extends StatefulWidget {
  final VoidCallback? onNext;

  const SkillsAndPreferences({super.key, this.onNext});

  @override
  State<SkillsAndPreferences> createState() => _SkillsAndPreferencesState();
}

class _SkillsAndPreferencesState extends State<SkillsAndPreferences> {
  String? _mainSkill = 'Sales Man';
  final List<String?> _additionalSkills = ['Cashier', 'None'];

  final List<String> _availableSkills = [
    'Sales Man',
    'Cashier',
    'Customer Service',
    'Store Manager',
    'Accountant',
    'Barista',
    'Receptionist',
    'Delivery Driver',
    'Waiter / Waitress',
    'Warehouse Worker',
    'None',
  ];

  void _addSkill() {
    setState(() {
      _additionalSkills.add('None');
    });
  }

  void _removeSkill(int index) {
    setState(() {
      _additionalSkills.removeAt(index);
    });
  }

  void _showSkillPicker({
    required BuildContext context,
    required String title,
    required String? currentValue,
    required ValueChanged<String> onSelected,
  }) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              const Divider(),
              Expanded(
                child: ListView.builder(
                  itemCount: _availableSkills.length,
                  itemBuilder: (context, index) {
                    final skill = _availableSkills[index];
                    final isSelected = skill == currentValue;
                    return ListTile(
                      title: Text(skill),
                      trailing: isSelected
                          ? const Icon(
                              Icons.check_circle_rounded,
                              color: AppColors.primary,
                            )
                          : null,
                      onTap: () {
                        onSelected(skill);
                        Navigator.pop(sheetContext);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Text(
          l10n.jobPreferencesSkills,
          style: textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: colors.onSurface,
          ),
        ),
        const SizedBox(height: 6),

        // Subtitle
        Text(
          l10n.jobPreferencesSkillsSubtitle,
          style: textTheme.bodyMedium?.copyWith(
            color: colors.outline,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 28),

        // 1. Main Skill (Required)
        _buildSkillField(
          context: context,
          label: l10n.mainSkill,
          isRequired: true,
          value: _mainSkill,
          prefixIcon: Icons.storefront_outlined,
          onTap: () {
            _showSkillPicker(
              context: context,
              title: l10n.mainSkill,
              currentValue: _mainSkill,
              onSelected: (selected) {
                setState(() {
                  _mainSkill = selected;
                });
              },
            );
          },
        ),

        const SizedBox(height: 20),

        // 2. Additional Dynamic Skills List
        ...List.generate(_additionalSkills.length, (index) {
          final skillNum = index + 2;
          final skillValue = _additionalSkills[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: _buildSkillField(
              context: context,
              label: l10n.skill(skillNum),
              isRequired: false,
              value: skillValue,
              prefixIcon: Icons.bolt_rounded,
              onDelete: () => _removeSkill(index),
              onTap: () {
                _showSkillPicker(
                  context: context,
                  title: l10n.skill(skillNum),
                  currentValue: skillValue,
                  onSelected: (selected) {
                    setState(() {
                      _additionalSkills[index] = selected;
                    });
                  },
                );
              },
            ),
          );
        }),

        // 3. Add Another Skill Button (Dashed Border)
        _buildAddSkillButton(context, l10n),

        const SizedBox(height: 48),

        // 4. Continue Button
        AppButton.primary(
          text: l10n.continueKeyword,
          onPressed: widget.onNext ?? () {},
          borderRadius: BorderRadius.circular(28),
          height: 52,
        ),
      ],
    );
  }

  Widget _buildSkillField({
    required BuildContext context,
    required String label,
    required bool isRequired,
    required String? value,
    required IconData prefixIcon,
    required VoidCallback onTap,
    VoidCallback? onDelete,
  }) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label with mandatory asterisk if required
        RichText(
          text: TextSpan(
            text: label,
            style: textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: colors.onSurface,
            ),
            children: [
              if (isRequired)
                const TextSpan(
                  text: ' *',
                  style: TextStyle(
                    color: AppColors.danger,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // Skill Container Input Box
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: AppColors.lightPrimaryContainer.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.primary,
                width: 1.2,
              ),
            ),
            child: Row(
              children: [
                // Icon Chip / Box
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.lightPrimaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    prefixIcon,
                    size: 18,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 12),

                // Selected Value Text
                Expanded(
                  child: Text(
                    value ?? 'Select Skill',
                    style: textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.onSurface,
                    ),
                  ),
                ),

                // Optional Delete Button
                if (onDelete != null)
                  IconButton(
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      color: AppColors.danger,
                      size: 20,
                    ),
                    splashRadius: 18,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 32,
                      minHeight: 32,
                    ),
                    onPressed: onDelete,
                  ),

                // Dropdown Arrow
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColors.primary,
                  size: 24,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddSkillButton(BuildContext context, S l10n) {
    return CustomPaint(
      painter: DashedBorderPainter(
        color: AppColors.primary,
        borderRadius: 14,
        dashWidth: 6,
        dashSpace: 4,
      ),
      child: InkWell(
        onTap: _addSkill,
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          height: 52,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.add_circle_outline_rounded,
                color: AppColors.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                l10n.addAnotherSkill,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double borderRadius;
  final double dashWidth;
  final double dashSpace;

  DashedBorderPainter({
    required this.color,
    this.strokeWidth = 1.2,
    this.borderRadius = 14.0,
    this.dashWidth = 6.0,
    this.dashSpace = 4.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(borderRadius),
    );

    final Path path = Path()..addRRect(rrect);
    final Path dashPath = Path();

    for (final PathMetric metric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < metric.length) {
        dashPath.addPath(
          metric.extractPath(distance, distance + dashWidth),
          Offset.zero,
        );
        distance += dashWidth + dashSpace;
      }
    }

    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(covariant DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.borderRadius != borderRadius;
  }
}
