import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';
import 'package:venture_edu_pro/data_modal/transport_model.dart';
import 'package:venture_edu_pro/data_modal/vendor_model.dart';

class TransportManagementController extends BaseController {
  final ApiRepository _api = Get.find<ApiRepository>();

  // Observable lists
  RxList<TransportModel> transports = <TransportModel>[].obs;
  RxList<VendorModel> vendors = <VendorModel>[].obs;
  RxList<VendorModel> transportVendors = <VendorModel>[].obs;

  // Search functionality
  RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadTransports();
    loadVendors();
  }

  /// Load all transports
  Future<void> loadTransports() async {
    try {
      setLoadingState(true);
      final response = await _api.getApi(EndPoints.getAllTransport);
      
      if (response.statusCode == 200) {
        final List data = response.body?['data'] ?? [];
        transports.assignAll(data.map((e) => TransportModel.fromJson(e)).toList());
      } else {
        showErrorMessage(message: 'Failed to load transports: Status ${response.statusCode}');
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to load transports: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh transports list
  Future<void> refreshTransports() async {
    await loadTransports();
  }

  /// Load all vendors
  Future<void> loadVendors() async {
    try {
      final response = await _api.getApi(EndPoints.getAllVendors);
      final List data = response.body?['data'] ?? [];
      vendors.assignAll(data.map((e) => VendorModel.fromJson(e)).toList());
      
      // Filter vendors with Transport Services category
      transportVendors.assignAll(vendors
          .where((vendor) => vendor.category == 'Transport Services')
          .toList());
    } catch (e) {
      showErrorMessage(message: 'Failed to load vendors: ${e.toString()}');
    }
  }

  /// Get filtered transports based on search query
  List<TransportModel> get filteredTransports {
    if (searchQuery.value.isEmpty) return transports;
    return transports.where((transport) {
      return transport.route.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
             transport.amount.toString().contains(searchQuery.value) ||
             (transport.busNo ?? '').toLowerCase().contains(searchQuery.value.toLowerCase()) ||
             (transport.routeNo ?? '').toLowerCase().contains(searchQuery.value.toLowerCase());
    }).toList();
  }

  /// Add new transport
  Future<void> addTransport(int? busId, String route, double amount, String? busNo, String? routeNo, List<String> busRoute) async {
    try {
      setLoadingState(true);
      final response = await _api.postApi(
        EndPoints.saveTransport,
        {
          'busId': busId ?? 0,
          'transportId': 0,
          'route': route,
          'amount': amount,
          'busNo': busNo,
          'routeNo': routeNo,
          'busRoute': busRoute,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Transport added successfully');
        await loadTransports();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to add transport: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Update transport
  Future<void> updateTransport(TransportModel transportModel, int? busId, String route, double amount, String? busNo, String? routeNo, List<String> busRoute) async {
    try {
      setLoadingState(true);
      final response = await _api.putApiCall(
        EndPoints.updateTransport,
        {
          'busId': busId ?? 0,
          'transportId': transportModel.transportId,
          'route': route,
          'amount': amount,
          'busNo': busNo,
          'routeNo': routeNo,
          'busRoute': busRoute,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Transport updated successfully');
        await loadTransports();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to update transport: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Delete transport
  Future<void> deleteTransport(TransportModel transportModel) async {
    try {
      setLoadingState(true);
      final response = await _api.deleteReq(
        EndPoints.deleteTransport,
        query: {'transportId': transportModel.transportId.toString()},
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Transport deleted successfully');
        await loadTransports();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to delete transport: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

}
