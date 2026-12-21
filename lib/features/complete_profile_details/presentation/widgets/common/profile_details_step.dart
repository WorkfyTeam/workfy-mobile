import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/app_button.dart';
// import 'package:workbridge/core/widgets/app_phone_input_field.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/steps/choose_path_step.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_bloc.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_event.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_state.dart';
import 'package:workbridge/generated/l10n.dart';

class ProfileDetailsStep extends StatefulWidget {
  final UserPath role;
  final VoidCallback? onNext;

  const ProfileDetailsStep({super.key, required this.role, this.onNext});

  @override
  State<ProfileDetailsStep> createState() => _ProfileDetailsStepState();
}

class _ProfileDetailsStepState extends State<ProfileDetailsStep> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _businessNameController = TextEditingController();
  final TextEditingController _industryController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  // late final _countryCode = TextEditingController(
  //   text: _parseContactPhone(widget.existingRepair?.contactPhone).$1,
  // );
  // late final _phoneController = TextEditingController(
  //   text: _parseContactPhone(widget.existingRepair?.contactPhone).$2,
  // );
  //
  // static (String, String) _parseContactPhone(String? raw) {
  //   if (raw == null || raw.trim().isEmpty) return ('+20', '');
  //   final trimmed = raw.trim();
  //   final match = RegExp(r'^(\+\d{1,4})\s*(.*)$').firstMatch(trimmed);
  //   if (match != null) {
  //     return (match.group(1)!, match.group(2)!);
  //   }
  //   return ('+20', trimmed);
  // }
  //
  // String? get _fullContactPhone {
  //   final phoneText = _phoneController.text.trim();
  //   if (phoneText.isEmpty) return null;
  //   var codeText = _countryCode.text.trim();
  //   if (codeText.isEmpty) {
  //     codeText = '+20';
  //   } else if (!codeText.startsWith('+')) {
  //     codeText = '+$codeText';
  //   }
  //   return '$codeText$phoneText';
  // }

  String? _selectedCity;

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

  @override
  void dispose() {
    _businessNameController.dispose();
    _industryController.dispose();
    _cityController.dispose();
    // _countryCode.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submitProfileDetails() {
    if (!_formKey.currentState!.validate()) return;

    if (widget.role == UserPath.jobSeeker) {
      context.read<CompleteProfileBloc>().add(
        UpdateBusinessProfileRequested(
          businessName: _businessNameController.text.trim(),
          industry: _industryController.text.trim(),
          location: _cityController.text.trim(),
        ),
      );
    } else {
      context.read<CompleteProfileBloc>().add(
        UpdateSeekerProfileRequested(location: _cityController.text.trim()),
      );
    }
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
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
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

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fillColor = isDark
        ? colors.surfaceContainerHigh
        : colors.surfaceContainer;
    final isBusiness = widget.role == UserPath.jobSeeker;

    return BlocListener<CompleteProfileBloc, CompleteProfileState>(
      listener: (context, state) {
        if (state is BusinessProfileUpdated || state is SeekerProfileUpdated) {
          if (widget.onNext != null) {
            widget.onNext!();
          } else {
            context.go(AppRoutes.home);
          }
        }
      },
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isBusiness ? l10n.businessDetails : l10n.basicInformation,
              style: textTheme.titleLarge?.copyWith(
                color: colors.onSurface,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),

            if (isBusiness) ...[
              AppTextField(
                controller: _businessNameController,
                label: l10n.businessName,
                hint: l10n.businessNameHint,
                isRequired: true,
                validator: (value) {
                  if (value == null || value.trim().length < 2) {
                    return l10n.businessNameLengthError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              AppTextField(
                controller: _industryController,
                label: l10n.industry,
                hint: l10n.industryHint,
              ),
              const SizedBox(height: 20),
            ],

            // Location / City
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
                // AppPhoneInputField(
                //   label: l10n.contactPhoneLabel,
                //   countryCodeController: _countryCode,
                //   phoneController: _phoneController,
                //   enabled: true,
                //   helperText: l10n.repairContactPhoneHelper,
                // ),
                Text(l10n.phoneNumber, style: textTheme.labelLarge),
                const SizedBox(height: 8),
                Row(
                  children: [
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
                          const Text('🇪🇬', style: TextStyle(fontSize: 18)),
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
            const SizedBox(height: 40),

            BlocBuilder<CompleteProfileBloc, CompleteProfileState>(
              builder: (context, state) {
                final isLoading = state is CompleteProfileLoading;
                return AppButton.primary(
                  text: l10n.continueKeyword,
                  isLoading: isLoading,
                  onPressed: _submitProfileDetails,
                  borderRadius: BorderRadius.circular(28),
                  height: 52,
                );
              },
            ),
            const SizedBox(height: 10),
            Center(
              child: TextButton(
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  context.go(AppRoutes.home);
                },
                child: Text(
                  '${l10n.skipForNow}?',
                  style: textTheme.labelLarge?.copyWith(color: colors.outline),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
