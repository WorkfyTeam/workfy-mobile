import 'package:material_ui/material_ui.dart';
import 'package:workbridge/generated/l10n.dart';
import 'app_button.dart';

/// A widget that displays error details as a centered popup dialog card.
class CustomErrorWidget extends StatelessWidget {
  final String? title;
  final String? message;
  final VoidCallback? onRetry;
  final String? retryText;
  final IconData icon;
  final bool isCard;
  final bool isCompact;
  final Widget? secondaryAction;
  final VoidCallback? onDismiss;
  final bool? showCloseButton;
  final bool _isNetwork;

  const CustomErrorWidget({
    super.key,
    this.title,
    this.message,
    this.onRetry,
    this.retryText,
    this.icon = Icons.error_outline_rounded,
    this.isCard = false,
    this.isCompact = false,
    this.secondaryAction,
    this.onDismiss,
    this.showCloseButton,
  }) : _isNetwork = false;

  const CustomErrorWidget.network({
    super.key,
    this.title,
    this.message,
    this.onRetry,
    this.retryText,
    this.isCard = false,
    this.isCompact = false,
    this.secondaryAction,
    this.onDismiss,
    this.showCloseButton,
    this.icon = Icons.wifi_off_rounded,
  }) : _isNetwork = true;

  /// Shows the error widget as a popup dialog over the active screen elements.
  static Future<T?> show<T>({
    required BuildContext context,
    String? title,
    String? message,
    VoidCallback? onRetry,
    String? retryText,
    IconData icon = Icons.error_outline_rounded,
    Widget? secondaryAction,
    VoidCallback? onDismiss,
    bool isNetwork = false,
    bool isCompact = false,
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      builder: (dialogContext) {
        final onRetryCallback = onRetry != null
            ? () {
                Navigator.of(dialogContext).pop();
                onRetry();
              }
            : null;
        final onDismissCallback =
            onDismiss ?? () => Navigator.of(dialogContext).pop();

        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 24,
          ),
          child: isNetwork
              ? CustomErrorWidget.network(
                  title: title,
                  message: message,
                  onRetry: onRetryCallback,
                  retryText: retryText,
                  icon: icon,
                  secondaryAction: secondaryAction,
                  onDismiss: onDismissCallback,
                  showCloseButton: true,
                  isCompact: isCompact,
                )
              : CustomErrorWidget(
                  title: title,
                  message: message,
                  onRetry: onRetryCallback,
                  retryText: retryText,
                  icon: icon,
                  secondaryAction: secondaryAction,
                  onDismiss: onDismissCallback,
                  showCloseButton: true,
                  isCompact: isCompact,
                ),
        );
      },
    );
  }

  /// Convenience method to show a network error popup dialog.
  static Future<T?> showNetwork<T>({
    required BuildContext context,
    String? title,
    String? message,
    VoidCallback? onRetry,
    String? retryText,
    Widget? secondaryAction,
    VoidCallback? onDismiss,
    bool isCompact = false,
    bool barrierDismissible = true,
  }) {
    return show<T>(
      context: context,
      title: title,
      message: message,
      onRetry: onRetry,
      retryText: retryText,
      icon: Icons.wifi_off_rounded,
      secondaryAction: secondaryAction,
      onDismiss: onDismiss,
      isNetwork: true,
      isCompact: isCompact,
      barrierDismissible: barrierDismissible,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;

    final effectiveMessage =
        message ?? (_isNetwork ? l10n.networkError : l10n.serverError);
    final effectiveRetryText = retryText ?? l10n.retry;
    final shouldShowClose = showCloseButton ?? (onDismiss != null);

    final cardContent = Container(
      constraints: const BoxConstraints(maxWidth: 360),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(isCompact ? 16 : 24),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.5),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            blurRadius: 28,
            offset: const Offset(0, 10),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isCompact ? 20.0 : 24.0,
              vertical: isCompact ? 20.0 : 28.0,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Error Icon Badge
                Container(
                  width: isCompact ? 56 : 64,
                  height: isCompact ? 56 : 64,
                  decoration: BoxDecoration(
                    color: colors.errorContainer.withValues(alpha: 0.7),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: colors.error.withValues(alpha: 0.2),
                      width: 4,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      icon,
                      color: colors.error,
                      size: isCompact ? 28 : 32,
                    ),
                  ),
                ),
                SizedBox(height: isCompact ? 14 : 18),

                // Error Title
                if (title != null) ...[
                  Text(
                    title!,
                    textAlign: TextAlign.center,
                    style: textTheme.titleMedium?.copyWith(
                      fontSize: isCompact ? 16 : 18,
                      fontWeight: FontWeight.bold,
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                ],

                // Error Message
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 300),
                  child: Text(
                    effectiveMessage,
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                ),

                // Actions (Retry / Secondary Action)
                if (onRetry != null || secondaryAction != null) ...[
                  SizedBox(height: isCompact ? 18 : 24),
                  if (onRetry != null)
                    AppButton.primary(
                      text: effectiveRetryText,
                      leadingIcon: const Icon(Icons.refresh_rounded, size: 18),
                      onPressed: onRetry,
                      width: double.infinity,
                      height: isCompact ? 44 : 48,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  if (secondaryAction != null) ...[
                    const SizedBox(height: 8),
                    secondaryAction!,
                  ],
                ],
              ],
            ),
          ),

          // Optional Top-Right Close Button
          if (shouldShowClose)
            PositionedDirectional(
              top: 8,
              end: 8,
              child: IconButton(
                onPressed: onDismiss,
                icon: Icon(
                  Icons.close_rounded,
                  size: 20,
                  color: colors.onSurfaceVariant,
                ),
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                splashRadius: 20,
              ),
            ),
        ],
      ),
    );

    return Center(child: cardContent);
  }
}
