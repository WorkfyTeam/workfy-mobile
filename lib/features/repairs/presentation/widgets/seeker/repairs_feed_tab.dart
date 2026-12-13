import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/empty_state_view.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/repair_card.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/features/repairs/presentation/widgets/seeker/repairs_filter_bottom_sheet.dart';
import 'package:workbridge/features/repairs/presentation/widgets/seeker/seeker_repair_card.dart';
import 'package:workbridge/generated/l10n.dart';

class RepairsFeedTab extends StatefulWidget {
  const RepairsFeedTab({super.key});

  @override
  State<RepairsFeedTab> createState() => _RepairsFeedTabState();
}

class _RepairsFeedTabState extends State<RepairsFeedTab> {
  final _searchController = TextEditingController();
  String? _selectedLocation;
  String? _selectedSkillId;
  double? _minBudget;

  @override
  void initState() {
    super.initState();
    _fetchOpenRepairs();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _fetchOpenRepairs() {
    final query = _searchController.text.trim();
    context.read<RepairsBloc>().add(
      LoadOpenRepairsEvent(
        search: query.isEmpty ? null : query,
        location: _selectedLocation,
        skillId: _selectedSkillId,
        minBudget: _minBudget,
        page: 1,
      ),
    );
  }

  Future<void> _openFilterBottomSheet() async {
    final result = await RepairsFilterBottomSheet.show(
      context,
      initialLocation: _selectedLocation,
      initialSkillId: _selectedSkillId,
      initialMinBudget: _minBudget,
    );
    if (result == null || !mounted) return;
    setState(() {
      _selectedLocation = result.location;
      _selectedSkillId = result.skillId;
      _minBudget = result.minBudget;
    });
    _fetchOpenRepairs();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final colors = Theme.of(context).colorScheme;
    final hasActiveFilters =
        _selectedLocation != null ||
        _selectedSkillId != null ||
        _minBudget != null;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: AppTextField.search(
                  hint: l10n.searchJobs,
                  controller: _searchController,
                  onFieldSubmitted: (_) => _fetchOpenRepairs(),
                ),
              ),
              const SizedBox(width: 10),
              IconButton(
                onPressed: _openFilterBottomSheet,
                icon: Icon(
                  Icons.filter_list_alt,
                  color: hasActiveFilters
                      ? colors.primary
                      : colors.onSurfaceVariant,
                ),
                style: IconButton.styleFrom(
                  backgroundColor: colors.surfaceContainer,
                  iconSize: 24,
                  padding: const EdgeInsets.all(14),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: BlocBuilder<RepairsBloc, RepairsState>(
            buildWhen: (previous, current) =>
                current is RepairsInitial ||
                current is RepairsLoading ||
                current is OpenRepairsLoaded ||
                current is RepairsFailure,
            builder: (context, state) {
              if (state is RepairsInitial || state is RepairsLoading) {
                return ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  itemBuilder: (_, _) => const RepairCardSkeleton(),
                );
              }

              if (state is RepairsFailure) {
                final isNetwork = state.failure is NetworkFailure;
                return isNetwork
                    ? CustomErrorWidget.network(
                        title: l10n.errorCouldNotConnect,
                        message: state.failure.message,
                        onRetry: _fetchOpenRepairs,
                      )
                    : CustomErrorWidget(
                        title: l10n.error,
                        message: state.failure.message,
                        onRetry: _fetchOpenRepairs,
                      );
              }

              if (state is OpenRepairsLoaded) {
                if (state.repairs.isEmpty) {
                  return EmptyStateView(
                    icon: Icons.home_repair_service_outlined,
                    title: l10n.noRepairsPostedYet,
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async => _fetchOpenRepairs(),
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 95),
                    itemCount: state.repairs.length,
                    itemBuilder: (context, index) {
                      final repair = state.repairs[index];
                      return SeekerRepairCard(
                        repair: repair,
                        onTap: () => context.push<void>(
                          AppRoutes.seekerRepairDetails,
                          extra: repair.id,
                        ),
                      );
                    },
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}
