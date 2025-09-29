import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';

class SummaryActionsCard extends StatelessWidget {
  final Map<String, dynamic> summaryData;
  final bool isFormReady;
  final bool isSubmitting;
  final VoidCallback? onSubmit;
  final VoidCallback? onClearAll;
  final VoidCallback? onSetSameMarks;

  const SummaryActionsCard({
    super.key,
    required this.summaryData,
    required this.isFormReady,
    required this.isSubmitting,
    this.onSubmit,
    this.onClearAll,
    this.onSetSameMarks,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Summary Card
        _buildSummaryCard(),
        
        SizedBox(height: 16.h),
        
        // Quick Actions Card
        _buildQuickActionsCard(),
      ],
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      width: double.infinity,
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: AppPaddings.all(8),
                decoration: BoxDecoration(
                  color: AppColor.accentContainer,
                  borderRadius: AppRadius.all(8),
                ),
                child: Icon(
                  Icons.summarize_rounded,
                  color: AppColor.accentColor,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                'Summary',
                style: MyTextTheme.largeBCB.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          
          // Summary Details
          _buildSummaryDetails(),
          
          SizedBox(height: 24.h),
          
          // Submit Button
          _buildSubmitButton(),
        ],
      ),
    );
  }

  Widget _buildSummaryDetails() {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.backgroundColor,
        borderRadius: AppRadius.all(12),
        border: Border.all(
          color: AppColor.borderColor,
        ),
      ),
      child: Column(
        children: [
          _buildSummaryRow('Class', summaryData['class']),
          _buildDivider(),
          _buildSummaryRow('Section', summaryData['section']),
          _buildDivider(),
          _buildSummaryRow('Subject', summaryData['subject']),
          _buildDivider(),
          _buildSummaryRow('Exam', summaryData['exam']),
          _buildDivider(),
          _buildSummaryRow('Students', '${summaryData['students']}'),
          _buildDivider(),
          _buildSummaryRow('Marks Entered', '${summaryData['marksEntered']}'),
          _buildDivider(),
          _buildSummaryRow('Result Date', summaryData['resultDate']),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: AppPaddings.symmetric(v: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$label:',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          Flexible(
            child: Text(
              value,
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 1,
      color: AppColor.dividerColor,
      margin: AppPaddings.symmetric(v: 4),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: !isSubmitting ? onSubmit : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.accentColor,
          foregroundColor: Colors.white,
          padding: AppPaddings.symmetric(v: 16),
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.all(12),
          ),
          elevation: 4,
          shadowColor: AppColor.accentColor.withOpacity(0.3),
        ),
        child: isSubmitting
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 20.w,
                    height: 20.w,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    'Saving...',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.save_rounded,
                    color: Colors.white,
                    size: 20.sp,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'Save Marks',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildQuickActionsCard() {
    return Container(
      width: double.infinity,
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: AppPaddings.all(8),
                decoration: BoxDecoration(
                  color: AppColor.primaryContainer,
                  borderRadius: AppRadius.all(8),
                ),
                child: Icon(
                  Icons.flash_on_rounded,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                'Quick Actions',
                style: MyTextTheme.largeBCB.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          
          // Quick Action Buttons
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  label: 'Clear All Marks',
                  icon: Icons.clear_all_rounded,
                  onPressed: onClearAll,
                  backgroundColor: AppColor.textTertiary.withOpacity(0.1),
                  textColor: AppColor.textTertiary,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildActionButton(
                  label: 'Set Same Marks for All',
                  icon: Icons.content_copy_rounded,
                  onPressed: onSetSameMarks,
                  backgroundColor: AppColor.primaryColor.withOpacity(0.1),
                  textColor: AppColor.primaryColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required VoidCallback? onPressed,
    required Color backgroundColor,
    required Color textColor,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        padding: AppPaddings.symmetric(v: 12, h: 8),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.all(8),
        ),
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18.sp),
          SizedBox(height: 4.h),
          Text(
            label,
            style: MyTextTheme.smallBCB.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
