import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/controllers/vendor_controller.dart';
import 'package:venture_edu_pro/data_modal/vendor_models.dart';
import 'package:venture_edu_pro/app_manager/no_data_found_widget.dart';

class VendorList extends StatelessWidget {
  final VendorController controller;

  const VendorList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.filteredVendors.isEmpty) {
        return const NoDataFoundWidget();
      }

      return ListView.builder(
        padding: AppPaddings.all(16),
        itemCount: controller.filteredVendors.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final vendor = controller.filteredVendors[index];
          return VendorCard(
            vendor: vendor,
            controller: controller,
            onTap: () => _showVendorDetailsBottomSheet(context, vendor),
          );
        },
      );
    });
  }

  void _showVendorDetailsBottomSheet(BuildContext context, VendorModel vendor) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          VendorDetailsBottomSheet(vendor: vendor, controller: controller),
    );
  }
}

class VendorCard extends StatelessWidget {
  final VendorModel vendor;
  final VendorController controller;
  final VoidCallback onTap;

  const VendorCard({
    super.key,
    required this.vendor,
    required this.controller,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppPaddings.only(bottom: 16),
      child: Material(
        elevation: 2,
        borderRadius: AppRadius.all(16),
        shadowColor: Colors.grey.withOpacity(0.2),
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.all(16),
          child: Container(
            padding: AppPaddings.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.white, Colors.grey[50]!],
              ),
              borderRadius: AppRadius.all(16),
              border: Border.all(color: Colors.grey[200]!, width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with avatar and status
                Row(
                  children: [
                    // Avatar
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColor.primaryColor,
                            AppColor.primaryColor.withOpacity(0.7),
                          ],
                        ),
                        borderRadius: AppRadius.all(25),
                      ),
                      child: Center(
                        child: Text(
                          controller.getVendorDisplayName(vendor).isNotEmpty
                              ? controller
                                    .getVendorDisplayName(vendor)[0]
                                    .toUpperCase()
                              : 'V',
                          style: MyTextTheme.bold(20, Colors.white),
                        ),
                      ),
                    ),
                    Spacing.w(16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.getVendorDisplayName(vendor),
                            style: MyTextTheme.bold(18, Colors.black87),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Spacing.h(4),
                          Text(
                            vendor.companyName,
                            style: MyTextTheme.normal(14, Colors.grey[600]!),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    _buildContractStatusChip(),
                  ],
                ),

                Spacing.h(20),

                // Info chips in a more organized layout
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildModernInfoChip(
                      Icons.category,
                      vendor.category,
                      const Color(0xFF3B82F6),
                    ),
                    _buildModernInfoChip(
                      Icons.phone,
                      controller.getVendorContactInfo(vendor),
                      const Color(0xFF10B981),
                    ),
                    if (vendor.email.isNotEmpty)
                      _buildModernInfoChip(
                        Icons.email,
                        vendor.email,
                        const Color(0xFFF59E0B),
                      ),
                    _buildModernInfoChip(
                      Icons.directions_bus,
                      '${vendor.buses.length} Buses',
                      const Color(0xFF8B5CF6),
                    ),
                  ],
                ),

                Spacing.h(16),

                // Contract dates with better styling
                if (vendor.contractStartdate.isNotEmpty ||
                    vendor.contractEndDate.isNotEmpty)
                  Container(
                    padding: AppPaddings.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: AppRadius.all(8),
                      border: Border.all(color: Colors.blue[200]!),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.calendar_month,
                          size: 16,
                          color: Colors.blue[700],
                        ),
                        Spacing.w(8),
                        Expanded(
                          child: Text(
                            vendor.contractStartdate.isNotEmpty &&
                                    vendor.contractEndDate.isNotEmpty
                                ? 'Contract: ${vendor.contractStartdate} - ${vendor.contractEndDate}'
                                : vendor.contractStartdate.isNotEmpty
                                ? 'Start: ${vendor.contractStartdate}'
                                : 'End: ${vendor.contractEndDate}',
                            style: MyTextTheme.normal(12, Colors.blue[700]!),
                          ),
                        ),
                      ],
                    ),
                  ),

                Spacing.h(16),

                // Action buttons with better styling
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Tap to view details',
                      style: MyTextTheme.normal(12, Colors.grey[500]!),
                    ),
                    Row(
                      children: [
                        _buildActionButton(
                          icon: Icons.upload_file,
                          color: Colors.green,
                          onPressed: () => _navigateToDocumentUpload(vendor),
                        ),
                        Spacing.w(8),
                        _buildActionButton(
                          icon: Icons.edit,
                          color: Colors.blue,
                          onPressed: () =>
                              controller.navigateToEditVendor(vendor),
                        ),
                        Spacing.w(8),
                        _buildActionButton(
                          icon: Icons.delete,
                          color: Colors.red,
                          onPressed: () => _showDeleteDialog(context),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContractStatusChip() {
    final status = controller.getContractStatus(vendor);
    final color = controller.getContractStatusColor(vendor);

    return Container(
      padding: AppPaddings.symmetric(h: 12, v: 6),
      decoration: BoxDecoration(
        color: _hexToColor(color).withOpacity(0.1),
        borderRadius: AppRadius.all(20),
        border: Border.all(color: _hexToColor(color).withOpacity(0.3)),
      ),
      child: Text(status, style: MyTextTheme.bold(12, _hexToColor(color))),
    );
  }

  Widget _buildModernInfoChip(IconData icon, String text, Color color) {
    return Container(
      padding: AppPaddings.symmetric(h: 12, v: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppRadius.all(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          Spacing.w(6),
          Flexible(
            child: Text(
              text,
              style: MyTextTheme.normal(12, color),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppRadius.all(18),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, size: 18, color: color),
        padding: EdgeInsets.zero,
      ),
    );
  }

  Color _hexToColor(String hex) {
    return Color(int.parse(hex.replaceAll('#', '0xFF')));
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all(16)),
        title: Text(
          'Delete Vendor',
          style: MyTextTheme.bold(18, Colors.black87),
        ),
        content: Text(
          'Are you sure you want to delete ${controller.getVendorDisplayName(vendor)}?',
          style: MyTextTheme.normal(14, Colors.grey[600]!),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: MyTextTheme.normal(14, Colors.grey[600]!),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              controller.deleteVendor(vendor);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text('Delete', style: MyTextTheme.bold(14, Colors.red)),
          ),
        ],
      ),
    );
  }

  void _navigateToDocumentUpload(VendorModel vendor) {
    Get.toNamed(
      AppRoutes.vendorDocumentUpload,
      arguments: {'vendorId': vendor.vendorId},
    );
  }
}

class VendorDetailsBottomSheet extends StatelessWidget {
  final VendorModel vendor;
  final VendorController controller;

  const VendorDetailsBottomSheet({
    super.key,
    required this.vendor,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            margin: AppPaddings.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: AppRadius.all(2),
            ),
          ),

          // Header
          Container(
            padding: AppPaddings.all(20),
            child: Row(
              children: [
                // Avatar
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColor.primaryColor,
                        AppColor.primaryColor.withOpacity(0.7),
                      ],
                    ),
                    borderRadius: AppRadius.all(30),
                  ),
                  child: Center(
                    child: Text(
                      controller.getVendorDisplayName(vendor).isNotEmpty
                          ? controller
                                .getVendorDisplayName(vendor)[0]
                                .toUpperCase()
                          : 'V',
                      style: MyTextTheme.bold(24, Colors.white),
                    ),
                  ),
                ),
                Spacing.w(16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.getVendorDisplayName(vendor),
                        style: MyTextTheme.bold(20, Colors.black87),
                      ),
                      Spacing.h(4),
                      Text(
                        vendor.companyName,
                        style: MyTextTheme.normal(16, Colors.grey[600]!),
                      ),
                      Spacing.h(8),
                      _buildContractStatusChip(),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(Icons.close, color: Colors.grey[600]),
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: AppPaddings.symmetric(h: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDetailSection(
                    'Contact Information',
                    Icons.contact_phone,
                    [
                      _buildDetailItem(
                        'Phone',
                        controller.getVendorContactInfo(vendor),
                        Icons.phone,
                      ),
                      if (vendor.email.isNotEmpty)
                        _buildDetailItem('Email', vendor.email, Icons.email),
                      if (vendor.address.isNotEmpty)
                        _buildDetailItem(
                          'Address',
                          vendor.address,
                          Icons.location_on,
                        ),
                    ],
                  ),

                  Spacing.h(24),

                  _buildDetailSection('Business Information', Icons.business, [
                    _buildDetailItem(
                      'Category',
                      vendor.category,
                      Icons.category,
                    ),
                    _buildDetailItem(
                      'Company',
                      vendor.companyName,
                      Icons.business_center,
                    ),
                    if (vendor.contactPerson.isNotEmpty)
                      _buildDetailItem(
                        'Contact Person',
                        vendor.contactPerson,
                        Icons.person,
                      ),
                  ]),

                  Spacing.h(24),

                  if (vendor.contractStartdate.isNotEmpty ||
                      vendor.contractEndDate.isNotEmpty)
                    _buildDetailSection('Contract Details', Icons.assignment, [
                      if (vendor.contractStartdate.isNotEmpty)
                        _buildDetailItem(
                          'Start Date',
                          vendor.contractStartdate,
                          Icons.calendar_today,
                        ),
                      if (vendor.contractEndDate.isNotEmpty)
                        _buildDetailItem(
                          'End Date',
                          vendor.contractEndDate,
                          Icons.event,
                        ),
                      if (vendor.udyamNumber.isNotEmpty)
                        _buildDetailItem(
                          'Udyam Number',
                          vendor.udyamNumber,
                          Icons.business,
                        ),
                    ]),

                  Spacing.h(24),

                  if (vendor.buses.isNotEmpty)
                    _buildDetailSection(
                      'Bus Fleet (${vendor.buses.length})',
                      Icons.directions_bus,
                      vendor.buses
                          .map((bus) => _buildBusDetailItem(bus))
                          .toList(),
                    ),

                  Spacing.h(24),

                  _buildDetailSection('Additional Information', Icons.info, [
                    if (vendor.aadharNumber.isNotEmpty)
                      _buildDetailItem(
                        'Aadhar Number',
                        vendor.aadharNumber,
                        Icons.credit_card,
                      ),
                    _buildDetailItem('Created', 'Recently', Icons.schedule),
                    _buildDetailItem(
                      'Status',
                      controller.getContractStatus(vendor),
                      Icons.info_outline,
                    ),
                  ]),

                  Spacing.h(32),

                  // Action buttons
                  Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                Navigator.of(context).pop();
                                _navigateToDocumentUpload(vendor);
                              },
                              icon: const Icon(Icons.upload_file, size: 18),
                              label: const Text('Upload Docs'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.green,
                                side: BorderSide(color: Colors.green),
                                padding: AppPaddings.symmetric(v: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: AppRadius.all(12),
                                ),
                              ),
                            ),
                          ),
                          Spacing.w(12),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                Navigator.of(context).pop();
                                controller.navigateToEditVendor(vendor);
                              },
                              icon: const Icon(Icons.edit, size: 18),
                              label: const Text('Edit Vendor'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColor.primaryColor,
                                side: BorderSide(color: AppColor.primaryColor),
                                padding: AppPaddings.symmetric(v: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: AppRadius.all(12),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Spacing.h(12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.of(context).pop();
                            _showDeleteDialog(context);
                          },
                          icon: const Icon(Icons.delete, size: 18),
                          label: const Text('Delete Vendor'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            padding: AppPaddings.symmetric(v: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: AppRadius.all(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  Spacing.h(20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSection(
    String title,
    IconData icon,
    List<Widget> children,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: AppColor.primaryColor),
            Spacing.w(8),
            Text(title, style: MyTextTheme.bold(16, Colors.black87)),
          ],
        ),
        Spacing.h(12),
        Container(
          padding: AppPaddings.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: AppRadius.all(12),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Padding(
      padding: AppPaddings.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          Spacing.w(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: MyTextTheme.normal(12, Colors.grey[600]!)),
                Spacing.h(2),
                Text(value, style: MyTextTheme.bold(14, Colors.black87)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBusDetailItem(BusModel bus) {
    return Container(
      margin: AppPaddings.only(bottom: 12),
      padding: AppPaddings.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.all(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.directions_bus, size: 16, color: Colors.blue[600]),
              Spacing.w(8),
              Text(
                'Bus ${bus.busNo}',
                style: MyTextTheme.bold(14, Colors.black87),
              ),
            ],
          ),
          Spacing.h(8),
          Row(
            children: [
              _buildBusInfoChip('Type', bus.busType, Colors.blue),
              Spacing.w(8),
              _buildBusInfoChip('Seats', '${bus.noOfSeats}', Colors.green),
            ],
          ),
          if (bus.driverName.isNotEmpty) ...[
            Spacing.h(8),
            Row(
              children: [
                Icon(Icons.person, size: 14, color: Colors.grey[600]),
                Spacing.w(4),
                Text(
                  'Driver: ${bus.driverName}',
                  style: MyTextTheme.normal(12, Colors.grey[600]!),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBusInfoChip(String label, String value, Color color) {
    return Container(
      padding: AppPaddings.symmetric(h: 8, v: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppRadius.all(6),
      ),
      child: Text('$label: $value', style: MyTextTheme.normal(11, color)),
    );
  }

  Widget _buildContractStatusChip() {
    final status = controller.getContractStatus(vendor);
    final color = controller.getContractStatusColor(vendor);

    return Container(
      padding: AppPaddings.symmetric(h: 12, v: 6),
      decoration: BoxDecoration(
        color: _hexToColor(color).withOpacity(0.1),
        borderRadius: AppRadius.all(16),
        border: Border.all(color: _hexToColor(color).withOpacity(0.3)),
      ),
      child: Text(status, style: MyTextTheme.bold(12, _hexToColor(color))),
    );
  }

  Color _hexToColor(String hex) {
    return Color(int.parse(hex.replaceAll('#', '0xFF')));
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all(16)),
        title: Text(
          'Delete Vendor',
          style: MyTextTheme.bold(18, Colors.black87),
        ),
        content: Text(
          'Are you sure you want to delete ${controller.getVendorDisplayName(vendor)}?',
          style: MyTextTheme.normal(14, Colors.grey[600]!),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: MyTextTheme.normal(14, Colors.grey[600]!),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              controller.deleteVendor(vendor);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text('Delete', style: MyTextTheme.bold(14, Colors.red)),
          ),
        ],
      ),
    );
  }

  void _navigateToDocumentUpload(VendorModel vendor) {
    Get.toNamed(
      AppRoutes.vendorDocumentUpload,
      arguments: {'vendorId': vendor.vendorId},
    );
  }
}
