import 'package:material_ui/material_ui.dart';
import 'package:workbridge/generated/l10n.dart';

class JobPaginationControl extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final ValueChanged<int> onPageChanged;

  const JobPaginationControl({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.colorScheme;
    final l10n = S.of(context);

    final isFirstPage = currentPage <= 1;
    final isLastPage = currentPage >= totalPages;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(
          top: BorderSide(color: colors.outlineVariant.withAlpha(80)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          OutlinedButton.icon(
            onPressed: isFirstPage
                ? null
                : () => onPageChanged(currentPage - 1),
            icon: const Icon(Icons.chevron_left_rounded, size: 20),
            label: Text(l10n.previousPage),
            style: OutlinedButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
          ),
          Row(
            children: [
              for (int p = 1; p <= totalPages; p++)
                if (totalPages <= 5 ||
                    (p - currentPage).abs() <= 1 ||
                    p == 1 ||
                    p == totalPages) ...[
                  if (totalPages > 5 &&
                      p == totalPages &&
                      (p - currentPage).abs() > 1)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2.0),
                      child: Text(
                        '...',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.outline,
                        ),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: InkWell(
                      onTap: p == currentPage ? null : () => onPageChanged(p),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: p == currentPage
                              ? colors.primary
                              : colors.surfaceContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '$p',
                          style: TextStyle(
                            color: p == currentPage
                                ? colors.onPrimary
                                : colors.onSurface,
                            fontWeight: p == currentPage
                                ? FontWeight.bold
                                : FontWeight.normal,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
            ],
          ),
          OutlinedButton(
            onPressed: isLastPage ? null : () => onPageChanged(currentPage + 1),
            style: OutlinedButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.nextPage),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right_rounded, size: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
