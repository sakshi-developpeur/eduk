import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/vendor_models.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/services/vendor_service.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';

class VendorController extends BaseController {
  final VendorService _vendorService = Get.find<VendorService>();

  // Observable variables
  final RxList<VendorModel> allVendors = <VendorModel>[].obs;
  final RxList<VendorModel> filteredVendors = <VendorModel>[].obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedCategory = ''.obs;
  final RxString sortBy = 'name'.obs;
  final RxBool isDeleting = false.obs;
  final RxMap<String, int> statistics = <String, int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _loadVendors();
  }

  /// Load all vendors
  Future<void> _loadVendors() async {
    try {
      setLoadingState(true);
      final response = await _vendorService.getAllVendors();
      allVendors.value = response.data;
      _applyFilters();
      _updateStatistics();
    } catch (e) {
      showErrorMessage(message: 'Failed to load vendors: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh vendors list
  Future<void> refreshVendors() async {
    await _loadVendors();
  }

  /// Search vendors
  void searchVendors(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  /// Filter by category
  void filterByCategory(String category) {
    selectedCategory.value = category;
    _applyFilters();
  }

  /// Sort vendors
  void sortVendors(String sortField) {
    sortBy.value = sortField;
    _applyFilters();
  }

  /// Apply filters and sorting
  void _applyFilters() {
    List<VendorModel> filtered = List.from(allVendors);

    // Apply search filter
    if (searchQuery.value.isNotEmpty) {
      filtered = filtered.where((vendor) {
        return vendor.name.toLowerCase().contains(
              searchQuery.value.toLowerCase(),
            ) ||
            vendor.category.toLowerCase().contains(
              searchQuery.value.toLowerCase(),
            ) ||
            vendor.companyName.toLowerCase().contains(
              searchQuery.value.toLowerCase(),
            ) ||
            vendor.email.toLowerCase().contains(
              searchQuery.value.toLowerCase(),
            );
      }).toList();
    }

    // Apply category filter
    if (selectedCategory.value.isNotEmpty) {
      filtered = filtered
          .where((vendor) => vendor.category == selectedCategory.value)
          .toList();
    }

    // Apply sorting
    filtered.sort((a, b) {
      switch (sortBy.value) {
        case 'name':
          return a.name.compareTo(b.name);
        case 'category':
          return a.category.compareTo(b.category);
        case 'company':
          return a.companyName.compareTo(b.companyName);
        case 'contract_start':
          return a.contractStartdate.compareTo(b.contractStartdate);
        case 'contract_end':
          return a.contractEndDate.compareTo(b.contractEndDate);
        default:
          return a.name.compareTo(b.name);
      }
    });

    filteredVendors.value = filtered;
  }

  /// Update statistics
  void _updateStatistics() {
    statistics.value = {
      'total': allVendors.length,
      'bus_agency': allVendors.where((v) => v.category == 'Bus Agency').length,
      'food_supplier': allVendors
          .where((v) => v.category == 'Food Supplier')
          .length,
      'other': allVendors.where((v) => v.category == 'Other').length,
    };
  }

  /// Delete vendor
  Future<void> deleteVendor(VendorModel vendor) async {
    try {
      isDeleting.value = true;
      await _vendorService.deleteVendor(vendor.vendorId);
      allVendors.removeWhere((v) => v.vendorId == vendor.vendorId);
      _applyFilters();
      _updateStatistics();
      showSuccessMessage(message: 'Vendor deleted successfully');
    } catch (e) {
      showErrorMessage(message: 'Failed to delete vendor: ${e.toString()}');
    } finally {
      isDeleting.value = false;
    }
  }

  /// Navigate to add vendor
  void navigateToAddVendor() async {
    final result = await Get.toNamed(AppRoutes.addVendor);
    if (result == true) {
      await _loadVendors();
    }
  }

  /// Navigate to edit vendor
  void navigateToEditVendor(VendorModel vendor) async {
    final result = await Get.toNamed(
      AppRoutes.addVendor,
      arguments: {'vendor': vendor, 'isEdit': true},
    );
    if (result == true) {
      await _loadVendors();
    }
  }

  /// Get vendor display name
  String getVendorDisplayName(VendorModel vendor) {
    return vendor.name.isNotEmpty ? vendor.name : vendor.companyName;
  }

  /// Get vendor contact info
  String getVendorContactInfo(VendorModel vendor) {
    if (vendor.phone.isNotEmpty) return vendor.phone;
    if (vendor.email.isNotEmpty) return vendor.email;
    return 'No contact info';
  }

  /// Get contract status
  String getContractStatus(VendorModel vendor) {
    final now = DateTime.now();
    final endDate = DateTime.tryParse(vendor.contractEndDate);

    if (endDate == null) return 'Unknown';

    if (endDate.isBefore(now)) return 'Expired';
    if (endDate.isBefore(now.add(const Duration(days: 30))))
      return 'Expiring Soon';
    return 'Active';
  }

  /// Get contract status color
  String getContractStatusColor(VendorModel vendor) {
    final status = getContractStatus(vendor);
    switch (status) {
      case 'Expired':
        return '#FF5252'; // Red
      case 'Expiring Soon':
        return '#FF9800'; // Orange
      case 'Active':
        return '#4CAF50'; // Green
      default:
        return '#9E9E9E'; // Grey
    }
  }
}
