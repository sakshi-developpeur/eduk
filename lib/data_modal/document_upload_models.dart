class DocumentUploadModel {
  final int studentId;
  final String? studentImg;
  final String? studentAadhar;
  final String? fatherAadhar;
  final String? motherAadhar;
  final String? birthCertificate;
  final String? transferCertificate;

  DocumentUploadModel({
    required this.studentId,
    this.studentImg,
    this.studentAadhar,
    this.fatherAadhar,
    this.motherAadhar,
    this.birthCertificate,
    this.transferCertificate,
  });

  Map<String, dynamic> toJson() {
    return {
      'studentId': studentId,
      'studentImg': studentImg,
      'studentAadhar': studentAadhar,
      'fatherAadhar': fatherAadhar,
      'motherAadhar': motherAadhar,
      'birthCertificate': birthCertificate,
      'transferCertificate': transferCertificate,
    };
  }

  factory DocumentUploadModel.fromJson(Map<String, dynamic> json) {
    return DocumentUploadModel(
      studentId: json['studentId'] ?? 0,
      studentImg: json['studentImg'],
      studentAadhar: json['studentAadhar'],
      fatherAadhar: json['fatherAadhar'],
      motherAadhar: json['motherAadhar'],
      birthCertificate: json['birthCertificate'],
      transferCertificate: json['transferCertificate'],
    );
  }
}

class DocumentUploadResponse {
  final bool success;
  final String message;
  final DocumentUploadModel? data;

  DocumentUploadResponse({
    required this.success,
    required this.message,
    this.data,
  });

  factory DocumentUploadResponse.fromJson(Map<String, dynamic> json) {
    return DocumentUploadResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? DocumentUploadModel.fromJson(json['data'])
          : null,
    );
  }
}
