class VendorModel {
  final int vendorId;
  final String name;
  final String category;
  final String contactPerson;
  final String phone;
  final String address;
  final String age;
  final String aadharNumber;
  final String panNumber;
  final String bankName;
  final String ifscCode;
  final String accountNumber;
  final String companyName;
  final String udyamNumber;
  final String contractStartdate;
  final String contractEndDate;
  final String email;
  final String role;
  final String password;
  final List<BusModel> buses;

  VendorModel({
    required this.vendorId,
    required this.name,
    required this.category,
    required this.contactPerson,
    required this.phone,
    required this.address,
    required this.age,
    required this.aadharNumber,
    required this.panNumber,
    required this.bankName,
    required this.ifscCode,
    required this.accountNumber,
    required this.companyName,
    required this.udyamNumber,
    required this.contractStartdate,
    required this.contractEndDate,
    required this.email,
    required this.role,
    required this.password,
    required this.buses,
  });

  factory VendorModel.fromJson(Map<String, dynamic> json) {
    return VendorModel(
      vendorId: json['vendorId'] ?? 0,
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      contactPerson: json['contactPerson'] ?? '',
      phone: json['phone'] ?? '',
      address: json['address'] ?? '',
      age: json['age'] ?? '',
      aadharNumber: json['aadharNumber'] ?? '',
      panNumber: json['panNumber'] ?? '',
      bankName: json['bankName'] ?? '',
      ifscCode: json['ifscCode'] ?? '',
      accountNumber: json['accountNumber'] ?? '',
      companyName: json['companyName'] ?? '',
      udyamNumber: json['udyamNumber'] ?? '',
      contractStartdate: json['contractStartdate'] ?? '',
      contractEndDate: json['contractEndDate'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? '',
      password: json['password'] ?? '',
      buses:
          (json['buses'] as List<dynamic>?)
              ?.map((bus) => BusModel.fromJson(bus))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'vendorId': vendorId,
      'name': name,
      'category': category,
      'contactPerson': contactPerson,
      'phone': phone,
      'address': address,
      'age': age,
      'aadharNumber': aadharNumber,
      'panNumber': panNumber,
      'bankName': bankName,
      'ifscCode': ifscCode,
      'accountNumber': accountNumber,
      'companyName': companyName,
      'udyamNumber': udyamNumber,
      'contractStartdate': contractStartdate,
      'contractEndDate': contractEndDate,
      'email': email,
      'role': role,
      'password': password,
      'buses': buses.map((bus) => bus.toJson()).toList(),
    };
  }

  VendorModel copyWith({
    int? vendorId,
    String? name,
    String? category,
    String? contactPerson,
    String? phone,
    String? address,
    String? age,
    String? aadharNumber,
    String? panNumber,
    String? bankName,
    String? ifscCode,
    String? accountNumber,
    String? companyName,
    String? udyamNumber,
    String? contractStartdate,
    String? contractEndDate,
    String? email,
    String? role,
    String? password,
    List<BusModel>? buses,
  }) {
    return VendorModel(
      vendorId: vendorId ?? this.vendorId,
      name: name ?? this.name,
      category: category ?? this.category,
      contactPerson: contactPerson ?? this.contactPerson,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      age: age ?? this.age,
      aadharNumber: aadharNumber ?? this.aadharNumber,
      panNumber: panNumber ?? this.panNumber,
      bankName: bankName ?? this.bankName,
      ifscCode: ifscCode ?? this.ifscCode,
      accountNumber: accountNumber ?? this.accountNumber,
      companyName: companyName ?? this.companyName,
      udyamNumber: udyamNumber ?? this.udyamNumber,
      contractStartdate: contractStartdate ?? this.contractStartdate,
      contractEndDate: contractEndDate ?? this.contractEndDate,
      email: email ?? this.email,
      role: role ?? this.role,
      password: password ?? this.password,
      buses: buses ?? this.buses,
    );
  }
}

class BusModel {
  final int busId;
  final String busNo;
  final String busType;
  final int noOfSeats;
  final String registrationNo;
  final String licenseNo;
  final String contactNumber;
  final String driverName;

  BusModel({
    required this.busId,
    required this.busNo,
    required this.busType,
    required this.noOfSeats,
    required this.registrationNo,
    required this.licenseNo,
    required this.contactNumber,
    required this.driverName,
  });

  factory BusModel.fromJson(Map<String, dynamic> json) {
    return BusModel(
      busId: json['busId'] ?? 0,
      busNo: json['busNo'] ?? '',
      busType: json['busType'] ?? '',
      noOfSeats: json['noOfSeats'] ?? 0,
      registrationNo: json['registrationNo'] ?? '',
      licenseNo: json['licenseNo'] ?? '',
      contactNumber: json['contactNumber'] ?? '',
      driverName: json['driverName'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'busId': busId,
      'busNo': busNo,
      'busType': busType,
      'noOfSeats': noOfSeats,
      'registrationNo': registrationNo,
      'licenseNo': licenseNo,
      'contactNumber': contactNumber,
      'driverName': driverName,
    };
  }

  BusModel copyWith({
    int? busId,
    String? busNo,
    String? busType,
    int? noOfSeats,
    String? registrationNo,
    String? licenseNo,
    String? contactNumber,
    String? driverName,
  }) {
    return BusModel(
      busId: busId ?? this.busId,
      busNo: busNo ?? this.busNo,
      busType: busType ?? this.busType,
      noOfSeats: noOfSeats ?? this.noOfSeats,
      registrationNo: registrationNo ?? this.registrationNo,
      licenseNo: licenseNo ?? this.licenseNo,
      contactNumber: contactNumber ?? this.contactNumber,
      driverName: driverName ?? this.driverName,
    );
  }
}

class VendorFormData {
  int vendorId;
  String name;
  String category;
  String contactPerson;
  String phone;
  String address;
  String age;
  String aadharNumber;
  String panNumber;
  String bankName;
  String ifscCode;
  String accountNumber;
  String companyName;
  String udyamNumber;
  String contractStartdate;
  String contractEndDate;
  String email;
  String role;
  String password;
  bool enableBusManagement;
  List<BusFormData> buses;

  VendorFormData({
    this.vendorId = 0,
    this.name = '',
    this.category = '',
    this.contactPerson = '',
    this.phone = '',
    this.address = '',
    this.age = '',
    this.aadharNumber = '',
    this.panNumber = '',
    this.bankName = '',
    this.ifscCode = '',
    this.accountNumber = '',
    this.companyName = '',
    this.udyamNumber = '',
    this.contractStartdate = '',
    this.contractEndDate = '',
    this.email = '',
    this.role = 'Vendor',
    this.password = '',
    this.enableBusManagement = false,
    List<BusFormData>? buses,
  }) : buses = buses ?? <BusFormData>[];

  void setDataFromVendor(VendorModel vendor) {
    vendorId = vendor.vendorId;
    name = vendor.name;
    category = vendor.category;
    contactPerson = vendor.contactPerson;
    phone = vendor.phone;
    address = vendor.address;
    age = vendor.age;
    aadharNumber = vendor.aadharNumber;
    panNumber = vendor.panNumber;
    bankName = vendor.bankName;
    ifscCode = vendor.ifscCode;
    accountNumber = vendor.accountNumber;
    companyName = vendor.companyName;
    udyamNumber = vendor.udyamNumber;
    contractStartdate = vendor.contractStartdate;
    contractEndDate = vendor.contractEndDate;
    email = vendor.email;
    role = vendor.role;
    password = vendor.password;
    enableBusManagement = vendor.buses.isNotEmpty;
    buses = vendor.buses.map((bus) => BusFormData.fromBusModel(bus)).toList();
  }

  VendorModel toVendorModel() {
    return VendorModel(
      vendorId: vendorId,
      name: name,
      category: category,
      contactPerson: contactPerson,
      phone: phone,
      address: address,
      age: age,
      aadharNumber: aadharNumber,
      panNumber: panNumber,
      bankName: bankName,
      ifscCode: ifscCode,
      accountNumber: accountNumber,
      companyName: companyName,
      udyamNumber: udyamNumber,
      contractStartdate: contractStartdate,
      contractEndDate: contractEndDate,
      email: email,
      role: role,
      password: password,
      buses: buses.map((bus) => bus.toBusModel()).toList(),
    );
  }
}

class BusFormData {
  int busId;
  String busNo;
  String busType;
  int noOfSeats;
  String registrationNo;
  String licenseNo;
  String contactNumber;
  String driverName;

  BusFormData({
    this.busId = 0,
    this.busNo = '',
    this.busType = '',
    this.noOfSeats = 0,
    this.registrationNo = '',
    this.licenseNo = '',
    this.contactNumber = '',
    this.driverName = '',
  });

  factory BusFormData.fromBusModel(BusModel bus) {
    return BusFormData(
      busId: bus.busId,
      busNo: bus.busNo,
      busType: bus.busType,
      noOfSeats: bus.noOfSeats,
      registrationNo: bus.registrationNo,
      licenseNo: bus.licenseNo,
      contactNumber: bus.contactNumber,
      driverName: bus.driverName,
    );
  }

  BusModel toBusModel() {
    return BusModel(
      busId: busId,
      busNo: busNo,
      busType: busType,
      noOfSeats: noOfSeats,
      registrationNo: registrationNo,
      licenseNo: licenseNo,
      contactNumber: contactNumber,
      driverName: driverName,
    );
  }

  BusFormData copyWith({
    int? busId,
    String? busNo,
    String? busType,
    int? noOfSeats,
    String? registrationNo,
    String? licenseNo,
    String? contactNumber,
    String? driverName,
  }) {
    return BusFormData(
      busId: busId ?? this.busId,
      busNo: busNo ?? this.busNo,
      busType: busType ?? this.busType,
      noOfSeats: noOfSeats ?? this.noOfSeats,
      registrationNo: registrationNo ?? this.registrationNo,
      licenseNo: licenseNo ?? this.licenseNo,
      contactNumber: contactNumber ?? this.contactNumber,
      driverName: driverName ?? this.driverName,
    );
  }
}

class VendorResponse {
  final List<VendorModel> data;
  final String message;
  final int status;

  VendorResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  factory VendorResponse.fromJson(Map<String, dynamic> json) {
    return VendorResponse(
      data:
          (json['data'] as List<dynamic>?)
              ?.map((vendor) => VendorModel.fromJson(vendor))
              .toList() ??
          [],
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}

class VendorCategory {
  static const List<String> categories = [
    'Bus Agency',
    'Food Supplier',
    'Stationery Supplier',
    'Maintenance Service',
    'Security Service',
    'Cleaning Service',
    'IT Service',
    'Traveller',
    'Other',
  ];
}

class BusType {
  static const List<String> types = [
    'Normal-Bus',
    'AC-Bus',
    'Mini-Bus',
    'School-Bus',
    'Other',
  ];
}
