import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/theme/theme_extension.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_review_entity.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/generated/l10n.dart';

class UserReviewsScreen extends StatefulWidget {
  final String userId;
  final String? userName;

  const UserReviewsScreen({
    super.key,
    required this.userId,
    this.userName,
  });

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
    context.read<RepairsBloc>().add(LoadUserReviewsEvent(userId: widget.userId));
  }

  String _formatDate(DateTime date) {
    final months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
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
      appBar: AppBar(
        title: Text(titleText),
      ),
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
                    ShimmerBox(width: double.infinity, height: 80, borderRadius: 16),
                    SizedBox(height: 16),
                    ShimmerBox(width: double.infinity, height: 100, borderRadius: 16),
                    SizedBox(height: 12),
                    ShimmerBox(width: double.infinity, height: 100, borderRadius: 16),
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
                    border: Border.all(
                      color: colors.primaryContainer,
                    ),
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
                                (summary.averageScore ?? 0.0).toStringAsFixed(1),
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
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.rate_review_outlined,
                                  size: 64,
                                  color: colors.outline,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  l10n.noReviewsYet,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : RefreshIndicator(
                          onRefresh: () async => _loadReviews(),
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            itemCount: reviews.length,
                            itemBuilder: (context, index) {
                              final review = reviews[index];
                              return _ReviewCard(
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

class _ReviewCard extends StatelessWidget {
  final RepairReviewEntity review;
  final String Function(DateTime) formatDate;
  final WorkBridgeThemeExtension palette;

  const _ReviewCard({
    required this.review,
    required this.formatDate,
    required this.palette,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final reviewerName = review.reviewerFirstName;
    final roleLabel = review.reviewerRole.name;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant.withAlpha(120)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: colors.secondaryContainer,
                child: Icon(
                  Icons.person_outline_rounded,
                  color: colors.onSecondaryContainer,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          reviewerName,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (roleLabel.isNotEmpty) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: palette.tagBackground,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              roleLabel.toUpperCase(),
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: palette.tagForeground,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      formatDate(review.createdAt),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.outline,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: List.generate(5, (index) {
                  final isFilled = (index + 1) <= review.score;
                  return Icon(
                    isFilled ? Icons.star_rounded : Icons.star_outline_rounded,
                    size: 18,
                    color: isFilled ? Colors.amber.shade700 : colors.outlineVariant,
                  );
                }),
              ),
            ],
          ),
          if (review.comment != null && review.comment!.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              review.comment!,
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.4,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
