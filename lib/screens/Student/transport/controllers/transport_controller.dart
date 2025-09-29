import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import '../../../../app_manager/user_data.dart';
import '../services/transport_service.dart';

class TransportController extends BaseController {
  final TransportService _transportService = Get.find<TransportService>();

  // Observable variables
  var transportData = Rxn<Map<String, dynamic>>();
  var studentName = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadTransportData();
  }

  /// Load transport data
  Future<void> _loadTransportData() async {
    try {
      setLoadingState(true);

      // Get student ID from local storage
      final studentId = UserData().getLoginData.studentId;
      if (studentId == null) {
        print('Student ID not found in local storage');
        return;
      }

      // Fetch transport details
      final data = await _transportService.getTransportDetails(studentId);
      if (data != null) {
        transportData.value = data;
        studentName.value = data['studentName'] ?? 'Student';
        print('Transport data loaded successfully');
      } else {
        print('Failed to load transport data');
      }
    } catch (e) {
      print('Error loading transport data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh transport data
  Future<void> refreshTransportData() async {
    await _loadTransportData();
  }

  /// Get bus number
  String getBusNumber() {
    final data = transportData.value;
    if (data == null) return 'N/A';
    return data['busNo'] ?? 'N/A';
  }

  /// Get driver name
  String getDriverName() {
    final data = transportData.value;
    if (data == null) return 'N/A';
    return data['driverName'] ?? 'N/A';
  }

  /// Get driver contact
  String getDriverContact() {
    final data = transportData.value;
    if (data == null) return 'N/A';
    return data['driverContact'] ?? 'N/A';
  }

  /// Get transport ID
  String getTransportId() {
    final data = transportData.value;
    if (data == null) return 'N/A';
    final transportId = data['transportId'];
    return transportId != null ? '#$transportId' : 'N/A';
  }

  /// Get bus ID
  String getBusId() {
    final data = transportData.value;
    if (data == null) return 'N/A';
    final busId = data['busId'];
    return busId != null ? '#$busId' : 'N/A';
  }

  /// Get monthly fee
  String getMonthlyFee() {
    final data = transportData.value;
    if (data == null) return 'N/A';
    final amount = data['amount'];
    return amount != null ? '₹${amount.toString()}' : 'N/A';
  }

  /// Get route information
  String getRouteInfo() {
    final data = transportData.value;
    if (data == null) return 'N/A';
    return data['transportRoute'] ?? 'N/A';
  }

  /// Check if transport is available
  bool hasTransport() {
    final data = transportData.value;
    if (data == null) return false;
    return data['transportRequired'] == true;
  }

  /// Get class and section info
  String getClassSectionInfo() {
    final data = transportData.value;
    if (data == null) return 'N/A';
    final className = data['className'] ?? '';
    final sectionName = data['sectionName'] ?? '';
    return '$className - $sectionName';
  }
}
