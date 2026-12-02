import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/generated/l10n.dart';

class ProfileDetailsStep extends StatefulWidget {
  final VoidCallback? onNext;

  const ProfileDetailsStep({super.key, this.onNext});

  @override
  State<ProfileDetailsStep> createState() => _ProfileDetailsStepState();
}

class _ProfileDetailsStepState extends State<ProfileDetailsStep> {
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();

  String? _selectedCity;
  String? _selectedGender;
  DateTime? _selectedDob;

  final List<String> _cities = [
    'Cairo',
    'Alexandria',
    'Giza',
    'Shubra El Kheima',
    'Port Said',
    'Suez',
    'Mansoura',
    'Tanta',
    'Asyut',
    'Ismailia',
    'Fayoum',
    'Zagazig',
    'Aswan',
    'Damietta',
    'Damanhur',
    'Minya',
    'Beni Suef',
    'Qena',
    'Sohag',
    'Hurghada',
    '6th of October',
    'Sharm El Sheikh',
  ];

  final List<String> _genders = ['Male', 'Female'];

  @override
  void dispose() {
    _cityController.dispose();
    _phoneController.dispose();
    _genderController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  void _handleFinish() {
    FocusScope.of(context).unfocus();
    context.go(AppRoutes.home);
  }

  void _showCityPicker(BuildContext context) {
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
                S.of(context).selectYourLocation,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              const Divider(),
              Expanded(
                child: ListView.builder(
                  itemCount: _cities.length,
                  itemBuilder: (context, index) {
                    final city = _cities[index];
                    final isSelected = city == _selectedCity;
                    return ListTile(
                      title: Text(city),
                      trailing: isSelected
                          ? Icon(
                              Icons.check_circle_rounded,
                              color: Theme.of(context).colorScheme.primary,
                            )
                          : null,
                      onTap: () {
                        setState(() {
                          _selectedCity = city;
                          _cityController.text = city;
                        });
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

  void _showGenderPicker(BuildContext context) {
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
                S.of(context).selectYourGender,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              const Divider(),
              ..._genders.map((gender) {
                final isSelected = gender == _selectedGender;
                return ListTile(
                  title: Text(gender),
                  trailing: isSelected
                      ? Icon(
                          Icons.check_circle_rounded,
                          color: Theme.of(context).colorScheme.primary,
                        )
                      : null,
                  onTap: () {
                    setState(() {
                      _selectedGender = gender;
                      _genderController.text = gender;
                    });
                    Navigator.pop(sheetContext);
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showDatePicker(BuildContext context) async {
    final now = DateTime.now();
    final initialDate = _selectedDob ?? DateTime(2005, 4, 30);
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1940),
      lastDate: now,
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDob = pickedDate;
        _dobController.text = _formatDate(pickedDate);
      });
    }
  }

  String _formatDate(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final fillColor = isDark ? colors.surfaceContainerHigh : colors.surfaceContainer;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Text(
          l10n.basicInformation,
          style: textTheme.titleLarge?.copyWith(
            color: colors.onSurface,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 24),

        // City
        AppTextField(
          controller: _cityController,
          label: l10n.city,
          hint: l10n.selectYourLocation,
          readOnly: true,
          onTap: () => _showCityPicker(context),
          suffixIcon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 24,
          ),
        ),
        const SizedBox(height: 20),

        // Phone Number Field
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.phoneNumber,
              style: textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                // Country Code Prefix Box
                Container(
                  height: 52,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: fillColor,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: colors.outlineVariant,
                      width: 1.0,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        '🇪🇬',
                        style: TextStyle(fontSize: 18),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '+20',
                        style: textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                // Phone Number Input
                Expanded(
                  child: AppTextField(
                    controller: _phoneController,
                    hint: '--- ---- ---',
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Gender
        AppTextField(
          controller: _genderController,
          label: l10n.gender,
          hint: l10n.selectYourGender,
          readOnly: true,
          onTap: () => _showGenderPicker(context),
          suffixIcon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 24,
          ),
        ),
        const SizedBox(height: 20),

        // Date of Birth
        AppTextField(
          controller: _dobController,
          label: l10n.dateOfBirth,
          hint: 'April 31, 2005',
          readOnly: true,
          onTap: () => _showDatePicker(context),
          suffixIcon: const Icon(
            Icons.calendar_today_outlined,
            size: 20,
          ),
        ),
        const SizedBox(height: 170),

        // Continue Button
        AppButton.primary(
          text: l10n.continueKeyword,
          onPressed: widget.onNext ?? () {},
          borderRadius: BorderRadius.circular(28),
          height: 52,
        ),
        const SizedBox(height: 10),
        Center(
          child: TextButton(
            onPressed: _handleFinish,
            child: Text('${l10n.skipForNow}?', style: textTheme.labelLarge?.copyWith(color: colors.outline)),
          ),
        ),
      ],
    );
  }
}
