import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/app_manager/no_data_found_widget.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../controllers/transport_controller.dart';
import '../widgets/bus_driver_section.dart';
import '../widgets/service_details_section.dart';

class TransportView extends BasePage<TransportController> {
  const TransportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor.withOpacity(0.1),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: AppColor.textPrimary,
            size: 20.sp,
          ),
        ),
        title: Text(
          'Transport Details',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading) {
            return LoadingWidget();
          }

          if (controller.transportData.value == null) {
            return NoDataFoundWidget();
          }

          if (!controller.hasTransport()) {
            return _buildNoTransportView();
          }

          return RefreshIndicator(
            onRefresh: () => controller.refreshTransportData(),
            color: AppColor.primaryColor,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  // Student Name Header
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 16.h,
                    ),
                    child: Text(
                      'Student: ${controller.studentName.value}',
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: AppColor.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  // Main Content
                  Container(
                    width: double.infinity,
                    margin: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.surfaceColor,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColor.shadowColor,
                          blurRadius: 10.r,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 20.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Route Information
                          _buildRouteInfo(),

                          SizedBox(height: 24.h),

                          // Two Column Layout - Responsive
                          LayoutBuilder(
                            builder: (context, constraints) {
                              // Use single column on small screens, two columns on larger screens
                              if (constraints.maxWidth < 600) {
                                return Column(
                                  children: [
                                    // Bus & Driver Details
                                    BusDriverSection(
                                      busNumber: controller.getBusNumber(),
                                      driverName: controller.getDriverName(),
                                      driverContact: controller
                                          .getDriverContact(),
                                    ),

                                    SizedBox(height: 24.h),

                                    // Service Details
                                    ServiceDetailsSection(
                                      transportId: controller.getTransportId(),
                                      busId: controller.getBusId(),
                                      monthlyFee: controller.getMonthlyFee(),
                                    ),
                                  ],
                                );
                              } else {
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Left Column - Bus & Driver Details
                                    Expanded(
                                      child: BusDriverSection(
                                        busNumber: controller.getBusNumber(),
                                        driverName: controller.getDriverName(),
                                        driverContact: controller
                                            .getDriverContact(),
                                      ),
                                    ),

                                    SizedBox(width: 16.w),

                                    // Right Column - Service Details
                                    Expanded(
                                      child: ServiceDetailsSection(
                                        transportId: controller
                                            .getTransportId(),
                                        busId: controller.getBusId(),
                                        monthlyFee: controller.getMonthlyFee(),
                                      ),
                                    ),
                                  ],
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 24.h),
                ],
              ),
            ),
          );
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.back(),
        backgroundColor: AppColor.primaryColor,
        child: Icon(
          Icons.arrow_back_rounded,
          color: AppColor.surfaceColor,
          size: 24.sp,
        ),
        mini: true,
      ),
    );
  }

  Widget _buildRouteInfo() {
    return Row(
      children: [
        Container(
          width: 40.w,
          height: 40.w,
          decoration: BoxDecoration(
            color: AppColor.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(
            Icons.route_rounded,
            size: 20.sp,
            color: AppColor.primaryColor,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Text(
            'Route: ${controller.getRouteInfo()}',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.bold,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ],
    );
  }

  Widget _buildNoTransportView() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.directions_bus_rounded,
              size: 80.sp,
              color: AppColor.textSecondary,
            ),
            SizedBox(height: 24.h),
            Text(
              'No Transport Service',
              style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
            ),
            SizedBox(height: 8.h),
            Text(
              'Transport service is not available for your account',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: Text(
                    'Go Back',
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.surfaceColor,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.textSecondary,
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 12.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                ElevatedButton.icon(
                  onPressed: () => controller.refreshTransportData(),
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(
                    'Refresh',
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.surfaceColor,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primaryColor,
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 12.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
