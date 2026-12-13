import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/generated/l10n.dart';

/// Displays a failure error popup dialog directly over the active screen elements.
Future<void> showFailureBottomSheet(
  BuildContext context,
  Failure failure, {
  VoidCallback? onRetry,
}) {
  final l10n = S.of(context);
  final isNetwork = failure is NetworkFailure;

  return CustomErrorWidget.show(
    context: context,
    isNetwork: isNetwork,
    title: isNetwork ? l10n.errorCouldNotConnect : l10n.error,
    message: failure.message.isNotEmpty
        ? failure.message
        : (isNetwork ? l10n.makeSureInternetConnection : l10n.serverError),
    onRetry: onRetry,
  );
}
