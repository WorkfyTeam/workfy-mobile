import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/steps/choose_path_step.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/features/repairs/presentation/widgets/homeowner/repair_request_card.dart';
import 'package:workbridge/generated/l10n.dart';

class HomeownerHomeView extends StatefulWidget {
  const HomeownerHomeView({super.key});
  @override
  State<HomeownerHomeView> createState() => _HomeownerHomeViewState();
}

class _HomeownerHomeViewState extends State<HomeownerHomeView> {
  RepairStatus? _filter;
  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() =>
      context.read<RepairsBloc>().add(LoadMyRepairsEvent(status: _filter));
  void _upload() => context.push(
    '${AppRoutes.completeProfileDetails}?step=1',
    extra: UserPath.jobSeeker,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final textTheme = Theme.of(context).textTheme;

    return RefreshIndicator(
      onRefresh: () async => _load(),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              l10n.myServices,
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state is! AuthAuthenticated || state.user.isVerified) return const SizedBox.shrink();
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.errorContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Verification required',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Verify your account before posting repair requests.',
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton(
                      onPressed: _upload,
                      child: const Text('Upload documents'),
                    ),
                  ],
                ),
              );
            },
          ),
          AppButton.primary(
            text: 'Post a Repair Request',
            leadingIcon: const Icon(Icons.add_home_work_outlined),
            onPressed: () => context.push(AppRoutes.createRepair),
          ),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _chip('All', null),
                ...RepairStatus.values.map((s) => _chip(s.value, s)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          BlocBuilder<RepairsBloc, RepairsState>(
            builder: (context, state) {
              if (state is RepairsInitial || state is RepairsLoading) return const Shimmer(child: ShimmerBox(height: 120));
              if (state is RepairsFailure)
                {
                return CustomErrorWidget(
                  title: 'Unable to load repairs',
                  message: state.failure.message,
                  onRetry: _load,
                );
              }
              if (state is MyRepairsLoaded) {
                if (state.repairs.isEmpty)
                  {
                  return const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(child: Text('No repair requests yet.')),
                  );
                }
                return Column(
                  children: state.repairs
                      .map(
                        (r) => RepairRequestCard(
                          repair: r,
                          onTap: () =>
                              context.push(AppRoutes.repairDetails, extra: r),
                        ),
                      )
                      .toList(),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, RepairStatus? status) => Padding(
    padding: const EdgeInsets.only(right: 8),
    child: ChoiceChip(
      label: Text(label),
      selected: _filter == status,
      onSelected: (_) {
        setState(() => _filter = status);
        _load();
      },
    ),
  );
}
