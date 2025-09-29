class LoginModal {
  String? accessToken;
  String? tokenType;
  String? role;
  String? email;
  String? userCode;
  int? userId;
  int? studentId;
  int? teacherId;
  int? vdendorId;
  int? staffId;

  LoginModal({
    this.accessToken,
    this.tokenType,
    this.role,
    this.email,
    this.userCode,
    this.userId,
    this.studentId,
    this.teacherId,
    this.vdendorId,
    this.staffId,
  });

  LoginModal.fromJson(Map<String, dynamic> json) {
    accessToken = json['accessToken'];
    tokenType = json['tokenType'];
    role = json['role'];
    email = json['email'];
    userCode = json['userCode'];
    userId = json['userId'];
    studentId = json['studentId'];
    teacherId = json['teacherId'];
    vdendorId = json['vdendorId'];
    staffId = json['staffId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['accessToken'] = accessToken;
    data['tokenType'] = tokenType;
    data['role'] = role;
    data['email'] = email;
    data['userCode'] = userCode;
    data['userId'] = userId;
    data['studentId'] = studentId;
    data['teacherId'] = teacherId;
    data['vdendorId'] = vdendorId;
    data['staffId'] = staffId;
    return data;
  }
}
