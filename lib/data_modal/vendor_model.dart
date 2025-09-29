class VendorModel {
  final int vendorId;
  final String name;
  final String category;
  final String contactPerson;
  final String phone;
  final String address;
  final String email;
  final List<BusModel> buses;

  VendorModel({
    required this.vendorId,
    required this.name,
    required this.category,
    required this.contactPerson,
    required this.phone,
    required this.address,
    required this.email,
    required this.buses,
  });

  factory VendorModel.fromJson(Map<String, dynamic> json) {
    return VendorModel(
      vendorId: json['vendorId'],
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      contactPerson: json['contactPerson'] ?? '',
      phone: json['phone'] ?? '',
      address: json['address'] ?? '',
      email: json['email'] ?? '',
      buses: json['buses'] != null 
          ? (json['buses'] as List).map((bus) => BusModel.fromJson(bus)).toList()
          : [],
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
      'email': email,
      'buses': buses.map((bus) => bus.toJson()).toList(),
    };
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
      busId: json['busId'],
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
}


