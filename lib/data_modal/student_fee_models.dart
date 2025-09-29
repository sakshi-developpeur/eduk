/// Student Fee Status Models
class StudentFeeStatus {
  final int studentId;
  final int feeMasterId;
  final int? transportId;
  final double tuitionFee;
  final double examFee;
  final double transportFee;
  final double totalPayable;
  final double totalPaid;
  final double balanceDue;
  final List<String> paidMonths;
  final String status;
  final String? lastPaymentDate;
  final String? lastPaymentMethod;

  StudentFeeStatus({
    required this.studentId,
    required this.feeMasterId,
    this.transportId,
    required this.tuitionFee,
    required this.examFee,
    required this.transportFee,
    required this.totalPayable,
    required this.totalPaid,
    required this.balanceDue,
    required this.paidMonths,
    required this.status,
    this.lastPaymentDate,
    this.lastPaymentMethod,
  });

  factory StudentFeeStatus.fromJson(Map<String, dynamic> json) {
    return StudentFeeStatus(
      studentId: json['studentId'] ?? 0,
      feeMasterId: json['feeMasterId'] ?? 0,
      transportId: json['transportId'],
      tuitionFee: (json['tuitionFee'] ?? 0).toDouble(),
      examFee: (json['examFee'] ?? 0).toDouble(),
      transportFee: (json['transportFee'] ?? 0).toDouble(),
      totalPayable: (json['totalPayable'] ?? 0).toDouble(),
      totalPaid: (json['totalPaid'] ?? 0).toDouble(),
      balanceDue: (json['balanceDue'] ?? 0).toDouble(),
      paidMonths: json['paidMonths'] != null
          ? List<String>.from(json['paidMonths'])
          : [],
      status: json['status'] ?? '',
      lastPaymentDate: json['lastPaymentDate'],
      lastPaymentMethod: json['lastPaymentMethod'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'studentId': studentId,
      'feeMasterId': feeMasterId,
      'transportId': transportId,
      'tuitionFee': tuitionFee,
      'examFee': examFee,
      'transportFee': transportFee,
      'totalPayable': totalPayable,
      'totalPaid': totalPaid,
      'balanceDue': balanceDue,
      'paidMonths': paidMonths,
      'status': status,
      'lastPaymentDate': lastPaymentDate,
      'lastPaymentMethod': lastPaymentMethod,
    };
  }

  // Helper methods
  bool get isPaid => status.toLowerCase() == 'paid';
  bool get hasPendingAmount => balanceDue > 0;
  double get paymentProgress =>
      totalPayable > 0 ? (totalPaid / totalPayable) : 0.0;
  int get paidMonthsCount => paidMonths.length;

  // Get fee breakdown
  Map<String, double> get feeBreakdown => {
    'Tuition Fee': tuitionFee,
    'Exam Fee': examFee,
    'Transport Fee': transportFee,
  };

  // Get status color based on payment status
  String get statusColor {
    switch (status.toLowerCase()) {
      case 'paid':
        return '#4CAF50'; // Green
      case 'partial':
        return '#FF9800'; // Orange
      case 'pending':
        return '#F44336'; // Red
      default:
        return '#757575'; // Grey
    }
  }

  // Get next payment month suggestion
  String? get nextPaymentMonth {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    for (String month in months) {
      if (!paidMonths.contains(month)) {
        return month;
      }
    }
    return null;
  }
}

/// Fee Status Response Model
class FeeStatusResponse {
  final StudentFeeStatus? data;
  final String message;
  final int status;

  FeeStatusResponse({this.data, required this.message, required this.status});

  factory FeeStatusResponse.fromJson(Map<String, dynamic> json) {
    return FeeStatusResponse(
      data: json['data'] != null
          ? StudentFeeStatus.fromJson(json['data'])
          : null,
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'data': data?.toJson(), 'message': message, 'status': status};
  }

  bool get isSuccess => status == 200;
}
