import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/generated/l10n.dart';

class RepairReviewBottomSheet extends StatefulWidget {
  final String repairId;

  const RepairReviewBottomSheet({super.key, required this.repairId});

  static void show(BuildContext context, String repairId) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => RepairReviewBottomSheet(repairId: repairId),
    );
  }

  @override
  State<RepairReviewBottomSheet> createState() => _RepairReviewBottomSheetState();
}

class _RepairReviewBottomSheetState extends State<RepairReviewBottomSheet> {
  int _score = 5;
  final _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submitReview() {
    final comment = _commentController.text.trim();
    context.read<RepairsBloc>().add(
          SubmitRepairReviewEvent(
            repairId: widget.repairId,
            score: _score,
            comment: comment.isEmpty ? null : comment,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return BlocListener<RepairsBloc, RepairsState>(
      listener: (context, state) {
        if (state is RepairReviewSubmittedSuccess) {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Review submitted successfully!')),
          );
        } else if (state is RepairsFailure) {
          final msg = state.failure.message;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(msg)),
          );
        }
      },
      child: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: colors.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Submit Review',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Rate your experience (1 - 5 stars):',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final starValue = index + 1;
                final isFilled = starValue <= _score;
                return IconButton(
                  iconSize: 36,
                  onPressed: () {
                    setState(() {
                      _score = starValue;
                    });
                  },
                  icon: Icon(
                    isFilled ? Icons.star_rounded : Icons.star_outline_rounded,
                    color: Colors.amber.shade700,
                  ),
                );
              }),
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _commentController,
              hint: 'Write your comments or feedback (optional)...',
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: AppButton(
                text: l10n.save,
                onPressed: _submitReview,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
