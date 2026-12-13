import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:workbridge/features/profile/presentation/bloc/profile_event.dart';
import 'package:workbridge/generated/l10n.dart';

class EditBioBottomSheet extends StatefulWidget {
  final String currentBio;

  const EditBioBottomSheet({super.key, required this.currentBio});

  static Future<void> show(BuildContext context, String currentBio) {
    final profileBloc = context.read<ProfileBloc>();
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => BlocProvider.value(
        value: profileBloc,
        child: EditBioBottomSheet(currentBio: currentBio),
      ),
    );
  }

  @override
  State<EditBioBottomSheet> createState() => _EditBioBottomSheetState();
}

class _EditBioBottomSheetState extends State<EditBioBottomSheet> {
  late final TextEditingController _bioController;

  @override
  void initState() {
    super.initState();
    _bioController = TextEditingController(text: widget.currentBio);
  }

  @override
  void dispose() {
    _bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return Padding(
      padding: EdgeInsetsDirectional.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        start: 16,
        end: 16,
        top: 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.editBio,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _bioController,
            hint: l10n.jobDescriptionHint,
            maxLines: 4,
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: AppButton.secondary(
                  text: l10n.cancel,
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppButton(
                  text: l10n.save,
                  onPressed: () {
                    final newBio = _bioController.text.trim();
                    context.read<ProfileBloc>().add(
                      UpdateSeekerBioEvent(newBio),
                    );
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
