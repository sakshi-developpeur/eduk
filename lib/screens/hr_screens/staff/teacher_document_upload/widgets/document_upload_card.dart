import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';

class DocumentUploadCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isRequired;
  final File? file;
  final String? error;
  final Function(BuildContext) onPickFile;
  final VoidCallback onRemoveFile;
  final String allowedTypes;

  const DocumentUploadCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isRequired,
    required this.file,
    this.error,
    required this.onPickFile,
    required this.onRemoveFile,
    required this.allowedTypes,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(8),
        border: Border.all(
          color: error != null ? AppColor.errorColor : AppColor.borderColor,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: AppPaddings.all(8),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.1),
                  borderRadius: AppRadius.all(4),
                ),
                child: Icon(icon, color: AppColor.primaryColor, size: 20.sp),
              ),
              Spacing.w(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          title,
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.surfaceColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (isRequired) ...[
                          Spacing.w(4),
                          Text(
                            '*',
                            style: MyTextTheme.mediumBCB.copyWith(
                              color: AppColor.errorColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                    Spacing.h(2),
                    Text(
                      subtitle,
                      style: MyTextTheme.smallBCB.copyWith(
                        color: AppColor.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          Spacing.h(12),

          // File Info or Upload Button
          if (file != null) ...[
            _buildFileInfo(),
            Spacing.h(8),
            _buildFileActions(context),
          ] else ...[
            _buildUploadButton(context),
          ],

          // Error Message
          if (error != null) ...[Spacing.h(8), _buildErrorMessage()],

          // Allowed Types Info
          _buildAllowedTypesInfo(),
        ],
      ),
    );
  }

  Widget _buildFileInfo() {
    return Container(
      padding: AppPaddings.all(12),
      decoration: BoxDecoration(
        color: AppColor.successColor.withOpacity(0.1),
        borderRadius: AppRadius.all(4),
        border: Border.all(color: AppColor.successColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(_getFileIcon(), color: AppColor.successColor, size: 20.sp),
          Spacing.w(8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getFileName(),
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.successColor,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Spacing.h(2),
                Text(
                  '${_getFileSize()} • ${_getFileExtension()}',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFileActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => onPickFile(context),
            icon: Icon(
              Icons.refresh,
              size: 16.sp,
              color: AppColor.primaryColor,
            ),
            label: Text(
              'Change File',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: OutlinedButton.styleFrom(
              padding: AppPaddings.vertical(8),
              side: BorderSide(color: AppColor.primaryColor),
              shape: RoundedRectangleBorder(borderRadius: AppRadius.all(4)),
            ),
          ),
        ),
        Spacing.w(8),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onRemoveFile,
            icon: Icon(
              Icons.delete_outline,
              size: 16.sp,
              color: AppColor.errorColor,
            ),
            label: Text(
              'Remove',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.errorColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: OutlinedButton.styleFrom(
              padding: AppPaddings.vertical(8),
              side: BorderSide(color: AppColor.errorColor),
              shape: RoundedRectangleBorder(borderRadius: AppRadius.all(4)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUploadButton(BuildContext context) {
    return GestureDetector(
      onTap: () => onPickFile(context),
      child: Container(
        width: double.infinity,
        padding: AppPaddings.vertical(20),
        decoration: BoxDecoration(
          color: AppColor.primaryColor.withOpacity(0.05),
          borderRadius: AppRadius.all(8),
          border: Border.all(
            color: AppColor.primaryColor.withOpacity(0.3),
            style: BorderStyle.solid,
          ),
        ),
        child: Column(
          children: [
            Icon(
              Icons.cloud_upload_outlined,
              color: AppColor.primaryColor,
              size: 32.sp,
            ),
            Spacing.h(8),
            Text(
              'Tap to Upload',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
              ),
            ),
            Spacing.h(4),
            Text(
              'Supported: $allowedTypes',
              style: MyTextTheme.smallBCB.copyWith(
                color: AppColor.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorMessage() {
    return Container(
      padding: AppPaddings.all(8),
      decoration: BoxDecoration(
        color: AppColor.errorColor.withOpacity(0.1),
        borderRadius: AppRadius.all(4),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: AppColor.errorColor, size: 16.sp),
          Spacing.w(8),
          Expanded(
            child: Text(
              error!,
              style: MyTextTheme.smallBCB.copyWith(
                color: AppColor.errorColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAllowedTypesInfo() {
    return Padding(
      padding: AppPaddings.only(top: 8),
      child: Text(
        'Allowed formats: $allowedTypes • Max size: 10MB',
        style: MyTextTheme.smallBCB.copyWith(
          color: AppColor.textSecondary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  IconData _getFileIcon() {
    if (file == null) return Icons.insert_drive_file;

    final extension = file!.path.split('.').last.toLowerCase();
    switch (extension) {
      case 'pdf':
        return Icons.picture_as_pdf;
      case 'jpg':
      case 'jpeg':
      case 'png':
      case 'gif':
        return Icons.image;
      default:
        return Icons.insert_drive_file;
    }
  }

  String _getFileName() {
    if (file == null) return '';
    return file!.path.split('/').last;
  }

  String _getFileSize() {
    if (file == null) return '';
    final sizeInMB = file!.lengthSync() / (1024 * 1024);
    return '${sizeInMB.toStringAsFixed(2)} MB';
  }

  String _getFileExtension() {
    if (file == null) return '';
    return file!.path.split('.').last.toUpperCase();
  }
}
