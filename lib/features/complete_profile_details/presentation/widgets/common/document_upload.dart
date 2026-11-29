import 'dart:ui';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/theme/app_colors.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/generated/l10n.dart';

/// Screen widget for uploading profile avatar and required documents.
typedef DocumentUpload = DocumentUploadScreen;

class DocumentUploadScreen extends StatefulWidget {
  final VoidCallback? onBack;
  final VoidCallback? onSave;
  final VoidCallback? onUploadNationalId;
  final VoidCallback? onUploadCriminalRecord;
  final VoidCallback? onUploadProfileImage;
  final String? nationalIdFileName;
  final String? criminalRecordFileName;

  const DocumentUploadScreen({
    super.key,
    this.onBack,
    this.onSave,
    this.onUploadNationalId,
    this.onUploadCriminalRecord,
    this.onUploadProfileImage,
    this.nationalIdFileName,
    this.criminalRecordFileName,
  });

  @override
  State<DocumentUploadScreen> createState() => _DocumentUploadScreenState();
}

class _DocumentUploadScreenState extends State<DocumentUploadScreen> {
  String? _nationalIdFile;
  String? _criminalRecordFile;

  @override
  void initState() {
    super.initState();
    _nationalIdFile = widget.nationalIdFileName;
    _criminalRecordFile = widget.criminalRecordFileName;
  }

  void _handleNationalIdUpload() {
    if (widget.onUploadNationalId != null) {
      widget.onUploadNationalId!();
    } else {
      setState(() {
        _nationalIdFile = 'national_id.jpg';
      });
    }
  }

  void _handleCriminalRecordUpload() {
    if (widget.onUploadCriminalRecord != null) {
      widget.onUploadCriminalRecord!();
    } else {
      setState(() {
        _criminalRecordFile = 'criminal_record.pdf';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final primaryTextColor = isDark ? theme.colorScheme.onSurface : AppColors.darkText;
    final secondaryTextColor = isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final mutedTextColor = isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // --- 1. Profile Avatar Header ---
        Center(
          child: Stack(
            children: [
              // Avatar Circle
              Container(
                width: 124,
                height: 124,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark ? AppColors.darkSurfaceHigh : const Color(0xFFE2EFEF),
                ),
                child: Center(
                  child: Icon(
                    Icons.person_outline_rounded,
                    size: 64,
                    color: isDark ? AppColors.white : AppColors.darkText,
                  ),
                ),
              ),
              // Floating Camera Badge
              Positioned(
                bottom: 2,
                right: 2,
                child: GestureDetector(
                  onTap: widget.onUploadProfileImage,
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary,
                    ),
                    child: const Icon(
                      Icons.camera_alt_rounded,
                      color: Colors.white,
                      size: 19,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Title
        Text(
          l10n.requiredDocuments,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: primaryTextColor,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 6),
        // Subtitle
        Text(
          l10n.requiredDocumentsSubtitle,
          style: TextStyle(
            fontSize: 14,
            color: secondaryTextColor,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 24),

        // --- Dashed Card 1: National ID Card ---
        _DashedDocumentCard(
          title: l10n.nationalIDCard,
          subtitle: 'Upload front and back side of your ID',
          buttonText: _nationalIdFile != null ? 'Change ID' : l10n.uploadID,
          uploadedFileName: _nationalIdFile,
          onTapUpload: _handleNationalIdUpload,
        ),
        const SizedBox(height: 16),

        // --- Dashed Card 2: Criminal Record ---
        _DashedDocumentCard(
          title: l10n.criminalRecord,
          subtitle: 'Upload a recent police clearance certificate',
          buttonText: _criminalRecordFile != null ? 'Change File' : l10n.uploadFile,
          uploadedFileName: _criminalRecordFile,
          onTapUpload: _handleCriminalRecordUpload,
        ),
        const SizedBox(height: 14),

        // --- Info Row ---
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.info_outline_rounded,
              size: 17,
              color: mutedTextColor,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                l10n.supportedFormats,
                style: TextStyle(
                  fontSize: 12.5,
                  color: mutedTextColor,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),

        // --- Save Button ---
        AppButton.primary(
          text: l10n.save,
          height: 52,
          backgroundColor: AppColors.primaryButton,
          borderRadius: BorderRadius.circular(26),
          onPressed: widget.onSave ?? () {},
        ),
        const SizedBox(height: 16),

        // --- Terms and Privacy Footer ---
        Center(
          child: Text.rich(
            TextSpan(
              text: 'By continuing, you agree to our ',
              style: TextStyle(
                fontSize: 12.5,
                color: secondaryTextColor,
              ),
              children: [
                TextSpan(
                  text: l10n.termsOfService,
                  style: const TextStyle(
                    color: AppColors.primary,
                    decoration: TextDecoration.underline,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const TextSpan(text: ' and '),
                TextSpan(
                  text: l10n.privacyPolicy,
                  style: const TextStyle(
                    color: AppColors.primary,
                    decoration: TextDecoration.underline,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const TextSpan(text: '.'),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

/// A card widget with a dashed rounded border for document upload.
class _DashedDocumentCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonText;
  final String? uploadedFileName;
  final VoidCallback onTapUpload;

  const _DashedDocumentCard({
    required this.title,
    required this.subtitle,
    required this.buttonText,
    this.uploadedFileName,
    required this.onTapUpload,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final primaryTextColor = isDark ? theme.colorScheme.onSurface : AppColors.darkText;
    final secondaryTextColor = isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    return CustomPaint(
      painter: _DashedBorderPainter(
        color: AppColors.primary.withValues(alpha: 0.8),
        strokeWidth: 1.5,
        dash: 6.0,
        gap: 4.0,
        borderRadius: 16.0,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 22.0, horizontal: 16.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          color: isDark ? AppColors.darkSurfaceLow.withValues(alpha: 0.5) : Colors.transparent,
        ),
        child: Column(
          children: [
            // Upload Tray Icon
            const Icon(
              Icons.file_download_outlined,
              color: AppColors.primary,
              size: 40,
            ),
            const SizedBox(height: 10),

            // Title
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: primaryTextColor,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 4),

            // Subtitle or Uploaded filename
            Text(
              uploadedFileName ?? subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: uploadedFileName != null ? AppColors.primary : secondaryTextColor,
                fontWeight: uploadedFileName != null ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
            const SizedBox(height: 14),

            // Pill Upload Button
            GestureDetector(
              onTap: onTapUpload,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurfaceHigh : const Color(0xFFDFF2EE),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  buttonText,
                  style: TextStyle(
                    color: isDark ? AppColors.darkSuccessText : AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 13.5,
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

/// CustomPainter for drawing dashed rounded rectangular borders.
class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dash;
  final double gap;
  final double borderRadius;

  const _DashedBorderPainter({
    required this.color,
    this.strokeWidth = 1.5,
    this.dash = 6.0,
    this.gap = 4.0,
    this.borderRadius = 16.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(borderRadius),
    );

    final Path path = Path()..addRRect(rrect);
    final Path dashPath = Path();

    for (final PathMetric metric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < metric.length) {
        dashPath.addPath(
          metric.extractPath(distance, distance + dash),
          Offset.zero,
        );
        distance += dash + gap;
      }
    }

    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.dash != dash ||
        oldDelegate.gap != gap ||
        oldDelegate.borderRadius != borderRadius;
  }
}
