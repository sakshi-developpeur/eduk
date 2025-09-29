class FeeModel {
  final int feeMasterId;
  final double tuitionFee;
  final double examFee;
  final int streamId;
  final int classId;
  final String? className;
  final String? streamName;

  FeeModel({
    required this.feeMasterId,
    required this.tuitionFee,
    required this.examFee,
    required this.streamId,
    required this.classId,
    this.className,
    this.streamName,
  });

  factory FeeModel.fromJson(Map<String, dynamic> json) {
    return FeeModel(
      feeMasterId: json['feeMasterId'] ?? 0,
      tuitionFee: (json['tuitionFee'] ?? 0).toDouble(),
      examFee: (json['examFee'] ?? 0).toDouble(),
      streamId: json['streamId'] ?? 0,
      classId: json['classId'] ?? 0,
      className: json['className'],
      streamName: json['streamName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'feeMasterId': feeMasterId,
      'tuitionFee': tuitionFee,
      'examFee': examFee,
      'streamId': streamId,
      'classId': classId,
      'className': className,
      'streamName': streamName,
    };
  }

  double get totalFee => tuitionFee + examFee;
}


