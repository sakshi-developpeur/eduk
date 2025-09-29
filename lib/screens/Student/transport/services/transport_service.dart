import '../../student_profile/services/profile_service.dart';

class TransportService {
  final ProfileService _profileService = ProfileService();

  /// Get transport details for student
  Future<Map<String, dynamic>?> getTransportDetails(int studentId) async {
    try {
      // Get student profile which contains transport information
      final studentProfile = await _profileService.getStudentProfile(studentId);

      if (studentProfile == null) {
        return null;
      }

      // Extract transport-related data
      return {
        'studentName':
            '${studentProfile.firstName ?? ''} ${studentProfile.lastName ?? ''}'
                .trim(),
        'transportRequired': studentProfile.transportRequired ?? false,
        'transportId': studentProfile.transportId,
        'busId': studentProfile.busId,
        'busNo': studentProfile.busNo,
        'driverName': studentProfile.driverName,
        'driverContact': studentProfile.driverContact,
        'transportRoute': studentProfile.transportRoute,
        'amount': studentProfile.amount,
        'classId': studentProfile.classId,
        'sectionId': studentProfile.sectionId,
        'className': studentProfile.className,
        'sectionName': studentProfile.sectionName,
      };
    } catch (e) {
      print('Error getting transport details: $e');
      return null;
    }
  }

  /// Check if student has transport
  bool hasTransport(Map<String, dynamic>? transportData) {
    if (transportData == null) return false;
    return transportData['transportRequired'] == true;
  }

  /// Get formatted transport fee
  String getFormattedFee(Map<String, dynamic>? transportData) {
    if (transportData == null) return 'N/A';
    final amount = transportData['amount'];
    if (amount == null) return 'N/A';
    return '₹${amount.toString()}';
  }

  /// Get transport route info
  String getRouteInfo(Map<String, dynamic>? transportData) {
    if (transportData == null) return 'N/A';
    return transportData['transportRoute'] ?? 'N/A';
  }
}
