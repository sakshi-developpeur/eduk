class TransportModel {
  final int? busId;
  final int transportId;
  final String route;
  final double amount;
  final String? busNo;
  final String? routeNo;
  final List<String>? busRoute;

  TransportModel({
    this.busId,
    required this.transportId,
    required this.route,
    required this.amount,
    this.busNo,
    this.routeNo,
    this.busRoute,
  });

  factory TransportModel.fromJson(Map<String, dynamic> json) {
    return TransportModel(
      busId: json['busId'],
      transportId: json['transportId'],
      route: json['route'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      busNo: json['busNo'],
      routeNo: json['routeNo'],
      busRoute: json['busRoute'] != null 
          ? List<String>.from(json['busRoute']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'busId': busId,
      'transportId': transportId,
      'route': route,
      'amount': amount,
      'busNo': busNo,
      'routeNo': routeNo,
      'busRoute': busRoute,
    };
  }
}


