import 'package:material_ui/material_ui.dart';
import 'package:workbridge/features/home/presentation/pages/home_screen.dart';
import 'package:workbridge/generated/l10n.dart';

class HomeFilterChips extends StatelessWidget {
  final HomeFeedFilter selectedFilter;
  final ValueChanged<HomeFeedFilter> onFilterChanged;
  final bool isBusinessOwner;
  final bool showMyJobsOnly;
  final ValueChanged<bool> onMyJobsToggled;

  const HomeFilterChips({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
    required this.isBusinessOwner,
    required this.showMyJobsOnly,
    required this.onMyJobsToggled,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ChoiceChip(
                showCheckmark: false,
                avatar: Icon(
                  Icons.grid_view_rounded,
                  size: 18,
                  color: selectedFilter == HomeFeedFilter.all
                      ? colors.onPrimaryContainer
                      : colors.onSurfaceVariant,
                ),
                label: Text(l10n.allPosts),
                selected: selectedFilter == HomeFeedFilter.all,
                onSelected: (_) => onFilterChanged(HomeFeedFilter.all),
                selectedColor: colors.primaryContainer,
                labelStyle: TextStyle(
                  color: selectedFilter == HomeFeedFilter.all
                      ? colors.onPrimaryContainer
                      : colors.onSurfaceVariant,
                  fontWeight: selectedFilter == HomeFeedFilter.all
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                showCheckmark: false,
                avatar: Icon(
                  Icons.work_outline_rounded,
                  size: 18,
                  color: selectedFilter == HomeFeedFilter.jobs
                      ? colors.onPrimaryContainer
                      : colors.onSurfaceVariant,
                ),
                label: Text(l10n.jobs),
                selected: selectedFilter == HomeFeedFilter.jobs,
                onSelected: (_) => onFilterChanged(HomeFeedFilter.jobs),
                selectedColor: colors.primaryContainer,
                labelStyle: TextStyle(
                  color: selectedFilter == HomeFeedFilter.jobs
                      ? colors.onPrimaryContainer
                      : colors.onSurfaceVariant,
                  fontWeight: selectedFilter == HomeFeedFilter.jobs
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                showCheckmark: false,
                avatar: Icon(
                  Icons.home_repair_service_rounded,
                  size: 18,
                  color: selectedFilter == HomeFeedFilter.services
                      ? colors.onPrimaryContainer
                      : colors.onSurfaceVariant,
                ),
                label: Text(l10n.homeServices),
                selected: selectedFilter == HomeFeedFilter.services,
                onSelected: (_) => onFilterChanged(HomeFeedFilter.services),
                selectedColor: colors.primaryContainer,
                labelStyle: TextStyle(
                  color: selectedFilter == HomeFeedFilter.services
                      ? colors.onPrimaryContainer
                      : colors.onSurfaceVariant,
                  fontWeight: selectedFilter == HomeFeedFilter.services
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
              const SizedBox(width: 8),
              if (isBusinessOwner &&
                  selectedFilter != HomeFeedFilter.services) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    FilterChip(
                      showCheckmark: false,
                      label: Text(l10n.myPostedJobsOnly),
                      selected: showMyJobsOnly,
                      onSelected: onMyJobsToggled,
                      selectedColor: colors.secondaryContainer,
                      labelStyle: TextStyle(
                        color: showMyJobsOnly
                            ? colors.onSecondaryContainer
                            : colors.onSurfaceVariant,
                        fontWeight: showMyJobsOnly
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
