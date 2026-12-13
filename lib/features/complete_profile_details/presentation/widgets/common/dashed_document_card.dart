import 'dart:io';
import 'dart:ui';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/theme/app_colors.dart';

class DashedDocumentCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonText;
  final String photoSelectedText;
  final String removePhotoTooltip;
  final XFile? imageFile;
  final bool isMockPhoto;
  final VoidCallback onTapUpload;
  final VoidCallback onRemove;

  const DashedDocumentCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.photoSelectedText,
    required this.removePhotoTooltip,
    this.imageFile,
    this.isMockPhoto = false,
    required this.onTapUpload,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final primaryTextColor = isDark
        ? theme.colorScheme.onSurface
        : AppColors.darkText;
    final secondaryTextColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return CustomPaint(
      painter: _DashedBorderPainter(
        color: AppColors.primary.withValues(alpha: 0.8),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 16.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          color: isDark
              ? AppColors.darkSurfaceLow.withValues(alpha: 0.5)
              : Colors.transparent,
        ),
        child: Column(
          children: [
            if (imageFile != null || isMockPhoto)
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      width: 140,
                      height: 100,
                      child: imageFile != null
                          ? Image.file(File(imageFile!.path), fit: BoxFit.cover)
                          : Container(
                              color: const Color(0xFFDFF2EE),
                              child: const Center(
                                child: Icon(
                                  Icons.account_circle,
                                  color: AppColors.primary,
                                  size: 64,
                                ),
                              ),
                            ),
                    ),
                  ),
                  PositionedDirectional(
                    top: 4,
                    end: 4,
                    child: Material(
                      color: Colors.black54,
                      shape: const CircleBorder(),
                      child: IconButton(
                        onPressed: onRemove,
                        tooltip: removePhotoTooltip,
                        icon: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 18,
                        ),
                        constraints: const BoxConstraints.tightFor(
                          width: 32,
                          height: 32,
                        ),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              )
            else
              const Icon(
                Icons.file_download_outlined,
                color: AppColors.primary,
                size: 36,
              ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: primaryTextColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              imageFile != null || isMockPhoto ? photoSelectedText : subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12.5,
                color: imageFile != null || isMockPhoto
                    ? AppColors.primary
                    : secondaryTextColor,
                fontWeight: imageFile != null || isMockPhoto
                    ? FontWeight.w600
                    : FontWeight.normal,
              ),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: onTapUpload,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkSurfaceHigh
                      : const Color(0xFFDFF2EE),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  buttonText,
                  style: TextStyle(
                    color: isDark
                        ? AppColors.darkSuccessText
                        : AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;

  const _DashedBorderPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      const Radius.circular(16.0),
    );

    final Path path = Path()..addRRect(rrect);
    final Path dashPath = Path();

    for (final PathMetric metric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < metric.length) {
        dashPath.addPath(
          metric.extractPath(distance, distance + 6.0),
          Offset.zero,
        );
        distance += 10.0;
      }
    }

    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
