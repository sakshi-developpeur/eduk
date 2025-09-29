import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import 'profile_info_card.dart';

class ContactInfoSection extends StatelessWidget {
  final String email;
  final String phone;
  final String address;

  const ContactInfoSection({
    Key? key,
    required this.email,
    required this.phone,
    required this.address,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ProfileInfoCard(
      title: 'Contact Information',
      icon: Icons.contact_phone_rounded,
      children: [
        _buildInfoRow(
          icon: Icons.email_rounded,
          label: 'Email Address',
          value: email,
          onTap: () => _launchEmail(email),
        ),
        _buildDivider(),
        _buildInfoRow(
          icon: Icons.phone_rounded,
          label: 'Phone Number',
          value: phone,
          onTap: () => _launchPhone(phone),
        ),
        _buildDivider(),
        _buildInfoRow(
          icon: Icons.location_on_rounded,
          label: 'Address',
          value: address,
          isMultiline: true,
        ),
      ],
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    VoidCallback? onTap,
    bool isMultiline = false,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        crossAxisAlignment: isMultiline
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon, size: 20.sp, color: AppColor.primaryColor),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2.h),
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    value,
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: onTap != null
                          ? AppColor.primaryColor
                          : AppColor.textPrimary,
                      fontWeight: FontWeight.w600,
                      decoration: onTap != null
                          ? TextDecoration.underline
                          : null,
                    ),
                    maxLines: isMultiline ? null : 1,
                    overflow: isMultiline ? null : TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          if (onTap != null) ...[
            SizedBox(width: 8.w),
            Icon(
              Icons.launch_rounded,
              size: 16.sp,
              color: AppColor.primaryColor,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 4.h),
      height: 1.h,
      color: AppColor.borderColor,
    );
  }

  void _launchEmail(String email) {
    // TODO: Implement email launch
    print('Launch email: $email');
  }

  void _launchPhone(String phone) {
    // TODO: Implement phone launch
    print('Launch phone: $phone');
  }
}
