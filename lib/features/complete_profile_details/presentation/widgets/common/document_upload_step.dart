import 'dart:ui';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/theme/app_colors.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_bloc.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_event.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_state.dart';
import 'package:workbridge/generated/l10n.dart';

typedef DocumentUpload = DocumentUploadScreen;

class DocumentUploadScreen extends StatefulWidget {
  final VoidCallback? onBack;
  final VoidCallback? onSave;
  final String? nationalIdFileName;
  final String? criminalRecordFileName;

  const DocumentUploadScreen({
    super.key,
    this.onBack,
    this.onSave,
    this.nationalIdFileName,
    this.criminalRecordFileName,
  });

  @override
  State<DocumentUploadScreen> createState() => _DocumentUploadScreenState();
}

class _DocumentUploadScreenState extends State<DocumentUploadScreen> {
  String? _nationalIdFrontFile;
  String? _nationalIdBackFile;
  String? _criminalRecordFile;

  void _handleUpload(DocumentType type) {
    // Demo path for verification document upload
    final samplePath = '/mock_path/${type.value}.jpg';
    context.read<CompleteProfileBloc>().add(
          UploadDocumentRequested(
            documentType: type,
            filePath: samplePath,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final primaryTextColor = isDark ? theme.colorScheme.onSurface : AppColors.darkText;
    final secondaryTextColor = isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final mutedTextColor = isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted;

    return BlocListener<CompleteProfileBloc, CompleteProfileState>(
      listener: (context, state) {
        if (state is DocumentUploaded) {
          setState(() {
            if (state.document.documentType == DocumentType.nationalIdFront) {
              _nationalIdFrontFile = 'Front ID uploaded';
            } else if (state.document.documentType == DocumentType.nationalIdBack) {
              _nationalIdBackFile = 'Back ID uploaded';
            } else if (state.document.documentType == DocumentType.criminalRecord) {
              _criminalRecordFile = 'Criminal record uploaded';
            }
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Document uploaded successfully')),
          );
        } else if (state is CompleteProfileFailure) {
          if (state.failure is ConflictFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Document already uploaded.')),
            );
          }
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark ? AppColors.darkSurfaceHigh : const Color(0xFFE2EFEF),
              ),
              child: Center(
                child: Icon(
                  Icons.verified_user_outlined,
                  size: 52,
                  color: isDark ? AppColors.white : AppColors.darkText,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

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
          Text(
            l10n.requiredDocumentsSubtitle,
            style: TextStyle(
              fontSize: 14,
              color: secondaryTextColor,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 24),

          // Card 1: National ID Front
          _DashedDocumentCard(
            title: 'National ID (Front)',
            subtitle: 'Upload front side of your ID',
            buttonText: _nationalIdFrontFile != null ? 'Uploaded' : l10n.uploadID,
            uploadedFileName: _nationalIdFrontFile,
            onTapUpload: () => _handleUpload(DocumentType.nationalIdFront),
          ),
          const SizedBox(height: 16),

          // Card 2: National ID Back
          _DashedDocumentCard(
            title: 'National ID (Back)',
            subtitle: 'Upload back side of your ID',
            buttonText: _nationalIdBackFile != null ? 'Uploaded' : l10n.uploadID,
            uploadedFileName: _nationalIdBackFile,
            onTapUpload: () => _handleUpload(DocumentType.nationalIdBack),
          ),
          const SizedBox(height: 16),

          // Card 3: Criminal Record
          _DashedDocumentCard(
            title: l10n.criminalRecord,
            subtitle: 'Upload a recent police clearance certificate',
            buttonText: _criminalRecordFile != null ? 'Uploaded' : l10n.uploadFile,
            uploadedFileName: _criminalRecordFile,
            onTapUpload: () => _handleUpload(DocumentType.criminalRecord),
          ),
          const SizedBox(height: 14),

          Row(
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
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          BlocBuilder<CompleteProfileBloc, CompleteProfileState>(
            builder: (context, state) {
              final isLoading = state is CompleteProfileLoading;
              return AppButton.primary(
                text: l10n.save,
                isLoading: isLoading,
                height: 52,
                backgroundColor: AppColors.primaryButton,
                borderRadius: BorderRadius.circular(26),
                onPressed: widget.onSave ?? () {},
              );
            },
          ),
          const SizedBox(height: 12),
          Center(
            child: TextButton(
              onPressed: widget.onSave,
              child: const Text('Skip for now'),
            ),
          ),
        ],
      ),
    );
  }
}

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
        padding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 16.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          color: isDark ? AppColors.darkSurfaceLow.withValues(alpha: 0.5) : Colors.transparent,
        ),
        child: Column(
          children: [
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
              uploadedFileName ?? subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12.5,
                color: uploadedFileName != null ? AppColors.primary : secondaryTextColor,
                fontWeight: uploadedFileName != null ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
            const SizedBox(height: 12),

            GestureDetector(
              onTap: onTapUpload,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurfaceHigh : const Color(0xFFDFF2EE),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  buttonText,
                  style: TextStyle(
                    color: isDark ? AppColors.darkSuccessText : AppColors.primary,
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
