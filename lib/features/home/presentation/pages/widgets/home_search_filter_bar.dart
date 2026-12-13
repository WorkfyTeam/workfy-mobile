import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/generated/l10n.dart';

class HomeSearchFilterBar extends StatelessWidget {
  final TextEditingController searchController;
  final ValueChanged<String> onFieldSubmitted;
  final VoidCallback onFilterPressed;

  const HomeSearchFilterBar({
    super.key,
    required this.searchController,
    required this.onFieldSubmitted,
    required this.onFilterPressed,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Row(
        children: [
          Expanded(
            child: AppTextField.search(
              hint: l10n.searchJobs,
              controller: searchController,
              onFieldSubmitted: onFieldSubmitted,
            ),
          ),
          const SizedBox(width: 10),
          IconButton(
            onPressed: onFilterPressed,
            icon: const Icon(Icons.filter_list_alt),
            style: IconButton.styleFrom(
              backgroundColor: colors.surfaceContainer,
              iconSize: 26,
              padding: const EdgeInsets.all(14),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
