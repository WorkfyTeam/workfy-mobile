import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/theme/app_colors.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_bloc.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_event.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_state.dart';
import 'package:workbridge/features/complete_profile_details/presentation/widgets/common/dashed_document_card.dart';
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
  final ImagePicker _imagePicker = ImagePicker();
  XFile? _nationalIdFrontFile;
  XFile? _nationalIdBackFile;
  XFile? _criminalRecordFile;
  bool _nationalIdFrontIsMock = false;
  bool _nationalIdBackIsMock = false;
  bool _criminalRecordIsMock = false;

  Future<void> _handleUpload(DocumentType type) async {
    final l10n = S.of(context);
    final source = await showModalBottomSheet<_DocumentPhotoSource>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () =>
                      Navigator.pop(context, _DocumentPhotoSource.gallery),
                  icon: const Icon(Icons.photo_library_outlined),
                  label: Text(l10n.pickFromGallery),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () =>
                      Navigator.pop(context, _DocumentPhotoSource.camera),
                  icon: const Icon(Icons.camera_alt_outlined),
                  label: Text(l10n.captureWithCamera),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () =>
                      Navigator.pop(context, _DocumentPhotoSource.mock),
                  icon: const Icon(Icons.image_outlined),
                  label: Text(l10n.tryMockPhoto),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (source == null || !mounted) return;

    XFile? pickedFile;

    if (source == _DocumentPhotoSource.mock) {
      try {
        final assetPath = 'assets/images/${type.value}.jpg';
        final data = await rootBundle.load(assetPath);
        final tempDirectory = await Directory.systemTemp.createTemp(
          'workbridge_documents_',
        );
        final tempFile = File('${tempDirectory.path}/${type.value}.jpg');

        await tempFile.writeAsBytes(
          data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
          flush: true,
        );
        pickedFile = XFile(tempFile.path);
      } on Exception {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.sampleImageLoadError)));
        }
        return;
      }
    } else {
      try {
        pickedFile = await _imagePicker.pickImage(
          source: source == _DocumentPhotoSource.gallery
              ? ImageSource.gallery
              : ImageSource.camera,
        );
      } on PlatformException catch (error) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                error.code == 'channel-error'
                    ? l10n.photoPickerUnavailable
                    : l10n.photoPickerOpenError,
              ),
            ),
          );
        }
        return;
      }
    }

    if (pickedFile == null) return;

    if (!mounted) return;
    setState(() {
      switch (type) {
        case DocumentType.nationalIdFront:
          _nationalIdFrontFile = pickedFile;
          _nationalIdFrontIsMock = source == _DocumentPhotoSource.mock;
        case DocumentType.nationalIdBack:
          _nationalIdBackFile = pickedFile;
          _nationalIdBackIsMock = source == _DocumentPhotoSource.mock;
        case DocumentType.criminalRecord:
          _criminalRecordFile = pickedFile;
          _criminalRecordIsMock = source == _DocumentPhotoSource.mock;
      }
    });

    final filePath = pickedFile.path;
    context.read<CompleteProfileBloc>().add(
      UploadDocumentRequested(documentType: type, filePath: filePath),
    );
  }

  void _handleSave() {
    final l10n = S.of(context);
    final missingDocuments = [
      if (_nationalIdFrontFile == null) l10n.nationalIdFront,
      if (_nationalIdBackFile == null) l10n.nationalIdBack,
      if (_criminalRecordFile == null) l10n.criminalRecord,
    ];

    if (missingDocuments.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.missingDocumentsError(missingDocuments.join(', ')),
          ),
        ),
      );
      return;
    }

    widget.onSave?.call();
  }

  void _removeDocument(DocumentType type) {
    setState(() {
      switch (type) {
        case DocumentType.nationalIdFront:
          _nationalIdFrontFile = null;
          _nationalIdFrontIsMock = false;
        case DocumentType.nationalIdBack:
          _nationalIdBackFile = null;
          _nationalIdBackIsMock = false;
        case DocumentType.criminalRecord:
          _criminalRecordFile = null;
          _criminalRecordIsMock = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final primaryTextColor = isDark
        ? theme.colorScheme.onSurface
        : AppColors.darkText;
    final secondaryTextColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;
    final mutedTextColor = isDark
        ? AppColors.darkTextMuted
        : AppColors.lightTextMuted;

    return BlocListener<CompleteProfileBloc, CompleteProfileState>(
      listener: (context, state) {
        if (state is DocumentUploaded) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.documentUploadedSuccess)));
        } else if (state is CompleteProfileFailure) {
          if (state.failure is ConflictFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.documentAlreadyUploaded)),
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
                color: isDark
                    ? AppColors.darkSurfaceHigh
                    : const Color(0xFFE2EFEF),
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
          DashedDocumentCard(
            title: l10n.nationalIdFront,
            subtitle: l10n.uploadIdFrontSubtitle,
            buttonText: l10n.uploadID,
            photoSelectedText: l10n.photoSelected,
            removePhotoTooltip: l10n.removePhoto,
            imageFile: _nationalIdFrontFile,
            isMockPhoto: _nationalIdFrontIsMock,
            onTapUpload: () => _handleUpload(DocumentType.nationalIdFront),
            onRemove: () => _removeDocument(DocumentType.nationalIdFront),
          ),
          const SizedBox(height: 16),

          // Card 2: National ID Back
          DashedDocumentCard(
            title: l10n.nationalIdBack,
            subtitle: l10n.uploadIdBackSubtitle,
            buttonText: l10n.uploadID,
            photoSelectedText: l10n.photoSelected,
            removePhotoTooltip: l10n.removePhoto,
            imageFile: _nationalIdBackFile,
            isMockPhoto: _nationalIdBackIsMock,
            onTapUpload: () => _handleUpload(DocumentType.nationalIdBack),
            onRemove: () => _removeDocument(DocumentType.nationalIdBack),
          ),
          const SizedBox(height: 16),

          // Card 3: Criminal Record
          DashedDocumentCard(
            title: l10n.criminalRecord,
            subtitle: l10n.uploadCriminalRecordSubtitle,
            buttonText: l10n.uploadFile,
            photoSelectedText: l10n.photoSelected,
            removePhotoTooltip: l10n.removePhoto,
            imageFile: _criminalRecordFile,
            isMockPhoto: _criminalRecordIsMock,
            onTapUpload: () => _handleUpload(DocumentType.criminalRecord),
            onRemove: () => _removeDocument(DocumentType.criminalRecord),
          ),
          const SizedBox(height: 14),

          Row(
            children: [
              Icon(Icons.info_outline_rounded, size: 17, color: mutedTextColor),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l10n.supportedFormats,
                  style: TextStyle(fontSize: 12.5, color: mutedTextColor),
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
                onPressed: isLoading ? null : _handleSave,
              );
            },
          ),
          const SizedBox(height: 12),
          Center(
            child: TextButton(
              onPressed: widget.onSave,
              child: Text(l10n.skipForNow),
            ),
          ),
        ],
      ),
    );
  }
}

enum _DocumentPhotoSource { gallery, camera, mock }
