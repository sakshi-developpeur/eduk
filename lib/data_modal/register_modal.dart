class RegisterModal {
  String? userId;
  String? userCode;
  String? name;
  String? email;
  String? contact;
  String? password;
  List<String>? roles;

  RegisterModal({
    this.userId,
    this.userCode,
    this.name,
    this.email,
    this.contact,
    this.password,
    this.roles,
  });

  RegisterModal.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    userCode = json['userCode'];
    name = json['name'];
    email = json['email'];
    contact = json['contact'];
    password = json['password'];
    roles = json['roles'] != null ? List<String>.from(json['roles']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['userCode'] = userCode;
    data['name'] = name;
    data['email'] = email;
    data['contact'] = contact;
    data['password'] = password;
    data['roles'] = roles;
    return data;
  }
}
