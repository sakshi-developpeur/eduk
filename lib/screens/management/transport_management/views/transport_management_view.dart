import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/data_modal/transport_model.dart';
import 'package:venture_edu_pro/screens/management/transport_management/controllers/transport_management_controller.dart';
import 'package:venture_edu_pro/screens/management/transport_management/widgets/add_edit_transport_dialog.dart';
import 'package:venture_edu_pro/screens/management/transport_management/widgets/delete_confirmation_dialog.dart';

class TransportManagementView extends StatelessWidget {
  const TransportManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TransportManagementController>(
      builder: (controller) => Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: MyAppbar(
          title: 'Transport Management',
          action: [
            IconButton(
              onPressed: () => controller.refreshTransports(),
              icon: const Icon(Icons.refresh_rounded),
              color: AppColor.primaryColor,
            ),
          ],
        ),
        body: Obx(() {
          if (controller.isLoading) {
            return _buildLoadingState();
          }

          return RefreshIndicator(
            onRefresh: controller.refreshTransports,
            color: AppColor.primaryColor,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  // Search Section
                  _buildSearchSection(controller),
                  
                  // Transport List
                  _buildTransportList(controller),
                  
                  // Bottom Spacing
                  SizedBox(height: 100.h),
                ],
              ),
            ),
          );
        }),
        floatingActionButton: _buildFloatingActionButton(controller),
      ),
    );
  }

  Widget _buildSearchSection(TransportManagementController controller) {
    return Container(
      margin: EdgeInsets.all(16.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: (value) => controller.searchQuery.value = value,
              decoration: InputDecoration(
                hintText: 'Search transports...',
                hintStyle: MyTextTheme.mediumBCN.copyWith(
                  fontSize: 14.sp,
                  color: const Color(0xFF94A3B8),
                ),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: Color(0xFF94A3B8),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: const BorderSide(color: AppColor.primaryColor),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 12.h,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120.w,
            height: 120.w,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(60.r),
            ),
            child: Icon(
              Icons.directions_bus_rounded,
              size: 60.w,
              color: const Color(0xFF94A3B8),
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'No Transport Routes Found',
            style: MyTextTheme.largeBCB.copyWith(
              fontSize: 18.sp,
              color: const Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Add your first transport route to get started',
            style: MyTextTheme.mediumBCN.copyWith(
              fontSize: 14.sp,
              color: const Color(0xFF64748B),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTransportList(TransportManagementController controller) {
    if (controller.filteredTransports.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      itemCount: controller.filteredTransports.length,
      itemBuilder: (context, index) {
        final transport = controller.filteredTransports[index];
        return _buildTransportCard(controller, transport, index + 1);
      },
    );
  }

  Widget _buildTransportCard(TransportManagementController controller, TransportModel transport, int serialNumber) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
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
                width: 32.w,
                height: 32.w,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Center(
                  child: Text(
                    serialNumber.toString(),
                    style: MyTextTheme.mediumBCB.copyWith(
                      fontSize: 14.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Distance: ${transport.route}',
                      style: MyTextTheme.mediumBCB.copyWith(
                        fontSize: 16.sp,
                        color: const Color(0xFF1E293B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Amount: ₹${transport.amount.toStringAsFixed(0)}',
                      style: MyTextTheme.mediumBCB.copyWith(
                        fontSize: 14.sp,
                        color: const Color(0xFF059669),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              _buildActionButtons(controller, transport),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Icon(
                Icons.confirmation_number_rounded,
                color: const Color(0xFF3B82F6),
                size: 16.w,
              ),
              SizedBox(width: 6.w),
              Text(
                'Registration Number: ${transport.busNo ?? 'N/A'}',
                style: MyTextTheme.mediumBCB.copyWith(
                  fontSize: 14.sp,
                  color: const Color(0xFF374151),
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Row(
            children: [
              Icon(
                Icons.route_rounded,
                color: const Color(0xFF8B5CF6),
                size: 16.w,
              ),
              SizedBox(width: 6.w),
              Text(
                'Bus Number: ${transport.routeNo ?? 'N/A'}',
                style: MyTextTheme.smallBCN.copyWith(
                  fontSize: 12.sp,
                  color: const Color(0xFF64748B),
                ),
              ),
            ],
          ),
          if (transport.busRoute != null && transport.busRoute!.isNotEmpty) ...[
            SizedBox(height: 8.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.location_on_rounded,
                  color: const Color(0xFFEF4444),
                  size: 16.w,
                ),
                SizedBox(width: 6.w),
                Expanded(
                  child: Text(
                    'Bus Stops: ${transport.busRoute!.join(', ')}',
                    style: MyTextTheme.smallBCN.copyWith(
                      fontSize: 12.sp,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionButtons(TransportManagementController controller, TransportModel transport) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36.w,
          height: 36.w,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF10B981), Color(0xFF059669)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(8.r),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF10B981).withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            onPressed: () => _showEditTransportDialog(controller, transport),
            icon: const Icon(Icons.edit_rounded, color: Colors.white, size: 18),
            padding: EdgeInsets.zero,
          ),
        ),
        SizedBox(width: 8.w),
        Container(
          width: 36.w,
          height: 36.w,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(8.r),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFEF4444).withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            onPressed: () => _showDeleteConfirmationDialog(controller, transport),
            icon: const Icon(Icons.delete_rounded, color: Colors.white, size: 18),
            padding: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }

  Widget _buildFloatingActionButton(TransportManagementController controller) {
    return Container(
      margin: EdgeInsets.only(right: 20.w, bottom: 20.h),
      child: FloatingActionButton.extended(
        onPressed: () => _showAddTransportDialog(controller),
        backgroundColor: AppColor.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: Text(
          'Add Transport',
          style: MyTextTheme.mediumBCB.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void _showAddTransportDialog(TransportManagementController controller) {
    Get.dialog(
      AddEditTransportDialog(
        onSave: (busId, route, amount, busNo, routeNo, busRoute) => 
            controller.addTransport(busId, route, amount, busNo, routeNo, busRoute),
        vendors: controller.transportVendors,
      ),
    );
  }

  void _showEditTransportDialog(TransportManagementController controller, TransportModel transport) {
    Get.dialog(
      AddEditTransportDialog(
        onSave: (busId, route, amount, busNo, routeNo, busRoute) => 
            controller.updateTransport(transport, busId, route, amount, busNo, routeNo, busRoute),
        vendors: controller.transportVendors,
        isEdit: true,
        initialRoute: transport.route,
        initialAmount: transport.amount,
        initialBusNo: transport.busNo,
        initialRouteNo: transport.routeNo,
        initialBusRoute: transport.busRoute,
        initialBusId: transport.busId,
      ),
    );
  }

  void _showDeleteConfirmationDialog(TransportManagementController controller, TransportModel transport) {
    Get.dialog(
      DeleteConfirmationDialog(
        title: 'Delete Transport',
        message: 'Are you sure you want to delete this transport route?',
        onConfirm: () => controller.deleteTransport(transport),
      ),
    );
  }
}
