class VendorDocumentModel {
  final int vendorId;
  final String? gstRegistration;
  final String? apeda;
  final String? aadharCard;
  final String? vendorImg;
  final String? drivingLicense;
  final String? pancard;
  final String? fssai;

  VendorDocumentModel({
    required this.vendorId,
    this.gstRegistration,
    this.apeda,
    this.aadharCard,
    this.vendorImg,
    this.drivingLicense,
    this.pancard,
    this.fssai,
  });

  Map<String, dynamic> toJson() {
    return {
      'vendorId': vendorId,
      'gstRegistration': gstRegistration,
      'apeda': apeda,
      'aadharCard': aadharCard,
      'vendorImg': vendorImg,
      'drivingLicense': drivingLicense,
      'pancard': pancard,
      'fssai': fssai,
    };
  }

  factory VendorDocumentModel.fromJson(Map<String, dynamic> json) {
    return VendorDocumentModel(
      vendorId: json['vendorId'] ?? 0,
      gstRegistration: json['gstRegistration'],
      apeda: json['apeda'],
      aadharCard: json['aadharCard'],
      vendorImg: json['vendorImg'],
      drivingLicense: json['drivingLicense'],
      pancard: json['pancard'],
      fssai: json['fssai'],
    );
  }
}

class VendorDocumentResponse {
  final bool success;
  final String message;
  final VendorDocumentModel? data;

  VendorDocumentResponse({
    required this.success,
    required this.message,
    this.data,
  });

  factory VendorDocumentResponse.fromJson(Map<String, dynamic> json) {
    return VendorDocumentResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? VendorDocumentModel.fromJson(json['data'])
          : null,
    );
  }
}

class VendorDocumentType {
  static const String gstRegistration = 'gstRegistration';
  static const String apeda = 'apeda';
  static const String aadharCard = 'aadharCard';
  static const String vendorImg = 'vendorImg';
  static const String drivingLicense = 'drivingLicense';
  static const String pancard = 'pancard';
  static const String fssai = 'fssai';

  static const List<String> allTypes = [
    gstRegistration,
    apeda,
    aadharCard,
    vendorImg,
    drivingLicense,
    pancard,
    fssai,
  ];

  static String getDisplayName(String type) {
    switch (type) {
      case gstRegistration:
        return 'GST Registration';
      case apeda:
        return 'APEDA Certificate';
      case aadharCard:
        return 'Aadhar Card';
      case vendorImg:
        return 'Vendor Image';
      case drivingLicense:
        return 'Driving License';
      case pancard:
        return 'PAN Card';
      case fssai:
        return 'FSSAI License';
      default:
        return type;
    }
  }

  static String getDescription(String type) {
    switch (type) {
      case gstRegistration:
        return 'GST registration certificate';
      case apeda:
        return 'Agricultural and Processed Food Products Export Development Authority certificate';
      case aadharCard:
        return 'Aadhar card document';
      case vendorImg:
        return 'Vendor profile image';
      case drivingLicense:
        return 'Driving license document';
      case pancard:
        return 'PAN card document';
      case fssai:
        return 'Food Safety and Standards Authority of India license';
      default:
        return 'Document';
    }
  }

  static bool isRequired(String type) {
    switch (type) {
      case vendorImg:
      case aadharCard:
      case pancard:
        return true;
      default:
        return false;
    }
  }
}
