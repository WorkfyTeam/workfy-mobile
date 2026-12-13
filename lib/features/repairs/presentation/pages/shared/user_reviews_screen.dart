import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/theme/theme_extension.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/empty_state_view.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/features/repairs/presentation/widgets/shared/review_card.dart';
import 'package:workbridge/generated/l10n.dart';

class UserReviewsScreen extends StatefulWidget {
  final String userId;
  final String? userName;

  const UserReviewsScreen({super.key, required this.userId, this.userName});

  @override
  State<UserReviewsScreen> createState() => _UserReviewsScreenState();
}

class _UserReviewsScreenState extends State<UserReviewsScreen> {
  @override
  void initState() {
    super.initState();
    _loadReviews();
  }

  void _loadReviews() {
    context.read<RepairsBloc>().add(
      LoadUserReviewsEvent(userId: widget.userId),
    );
  }

  String _formatDate(DateTime date) {
    final months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];
    final day = date.day.toString().padLeft(2, '0');
    return '$day ${months[date.month - 1]}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = theme.extension<WorkBridgeThemeExtension>()!;

    final titleText = widget.userName != null
        ? '${widget.userName} - ${l10n.userReviews}'
        : l10n.userReviews;

    return Scaffold(
      appBar: AppBar(title: Text(titleText)),
      body: BlocBuilder<RepairsBloc, RepairsState>(
        buildWhen: (previous, current) =>
            current is RepairsLoading ||
            current is UserReviewsLoaded ||
            current is RepairsFailure,
        builder: (context, state) {
          if (state is RepairsLoading) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Shimmer(
                child: Column(
                  children: [
                    ShimmerBox(
                      width: double.infinity,
                      height: 80,
                      borderRadius: 16,
                    ),
                    SizedBox(height: 16),
                    ShimmerBox(
                      width: double.infinity,
                      height: 100,
                      borderRadius: 16,
                    ),
                    SizedBox(height: 12),
                    ShimmerBox(
                      width: double.infinity,
                      height: 100,
                      borderRadius: 16,
                    ),
                  ],
                ),
              ),
            );
          }

          if (state is RepairsFailure) {
            final isNetwork = state.failure is NetworkFailure;
            return isNetwork
                ? CustomErrorWidget.network(
                    title: l10n.errorCouldNotConnect,
                    message: state.failure.message,
                    onRetry: _loadReviews,
                  )
                : CustomErrorWidget(
                    title: l10n.error,
                    message: state.failure.message,
                    onRetry: _loadReviews,
                  );
          }

          if (state is UserReviewsLoaded) {
            final summary = state.summary;
            final reviews = summary.reviews;

            return Column(
              children: [
                // Header Rating Summary Card
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer.withAlpha(100),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: colors.primaryContainer),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.star_rounded,
                        size: 48,
                        color: Colors.amber.shade700,
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                (summary.averageScore ?? 0.0).toStringAsFixed(
                                  1,
                                ),
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                " / 5.0",
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: colors.outline,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n.reviewsTotal(summary.reviewCount),
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.outline,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: reviews.isEmpty
                      ? EmptyStateView(
                          icon: Icons.rate_review_outlined,
                          title: l10n.noReviewsYet,
                        )
                      : RefreshIndicator(
                          onRefresh: () async => _loadReviews(),
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            itemCount: reviews.length,
                            itemBuilder: (context, index) {
                              final review = reviews[index];
                              return ReviewCard(
                                review: review,
                                formatDate: _formatDate,
                                palette: palette,
                              );
                            },
                          ),
                        ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
