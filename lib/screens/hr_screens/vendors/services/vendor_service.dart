import 'package:get/get.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/data_modal/vendor_models.dart';

class VendorService {
  final ApiRepository _apiProvider = Get.find<ApiRepository>();

  /// Get all vendors
  Future<VendorResponse> getAllVendors() async {
    try {
      final response = await _apiProvider.getApi(EndPoints.getAllVendors);
      return VendorResponse.fromJson(response.body);
    } catch (e) {
      throw Exception('Failed to fetch vendors: $e');
    }
  }

  /// Save vendor
  Future<Map<String, dynamic>> saveVendor(VendorModel vendor) async {
    try {
      final response = await _apiProvider.postApi(
        EndPoints.saveVendor,
        vendor.toJson(),
      );
      return response.body;
    } catch (e) {
      throw Exception('Failed to save vendor: $e');
    }
  }

  /// Update vendor
  Future<Map<String, dynamic>> updateVendor(VendorModel vendor) async {
    try {
      final response = await _apiProvider.putApiCall(
        EndPoints.updateVendor,
        vendor.toJson(),
      );
      return response.body;
    } catch (e) {
      throw Exception('Failed to update vendor: $e');
    }
  }

  /// Delete vendor
  Future<Map<String, dynamic>> deleteVendor(int vendorId) async {
    try {
      final response = await _apiProvider.deleteReq(
        '${EndPoints.deleteVendor}?vendorId=$vendorId',
      );
      return response.body;
    } catch (e) {
      throw Exception('Failed to delete vendor: $e');
    }
  }
}
