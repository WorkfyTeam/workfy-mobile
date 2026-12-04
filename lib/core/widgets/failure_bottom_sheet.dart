import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/generated/l10n.dart';

Future<void> showFailureBottomSheet(
  BuildContext context,
  Failure failure, {
  VoidCallback? onRetry,
}) {
  final l10n = S.of(context);
  final isNetwork = failure is NetworkFailure;

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (sheetContext) => Padding(
      padding: const EdgeInsets.all(16.0),
      child: isNetwork
          ? CustomErrorWidget.network(
              title: l10n.errorCouldNotConnect,
              message: failure.message.isNotEmpty
                  ? failure.message
                  : l10n.makeSureInternetConnection,
              onRetry: () {
                Navigator.pop(sheetContext);
                onRetry?.call();
              },
            )
          : CustomErrorWidget(
              title: l10n.error,
              message: failure.message.isNotEmpty
                  ? failure.message
                  : l10n.serverError,
              onRetry: () {
                Navigator.pop(sheetContext);
                onRetry?.call();
              },
            ),
    ),
  );
}
