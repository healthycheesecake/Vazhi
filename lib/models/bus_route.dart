class BusRoute {
  final String id;
  final String operatorName;
  final String busType;
  final String departureTime;
  final String arrivalTime;
  final double fare;
  final double rating;
  final List<Map<String, double>> routePoints;
  final List<BusStop> stops;
  final bool isAc;
  final int seatsAvailable;

  BusRoute({
    required this.id,
    required this.operatorName,
    required this.busType,
    required this.departureTime,
    required this.arrivalTime,
    required this.fare,
    this.rating = 4.2,
    required this.routePoints,
    required this.stops,
    this.isAc = false,
    this.seatsAvailable = 40,
  });

  String get formattedFare => '₹${fare.toStringAsFixed(0)}';
  String get formattedDeparture => departureTime;
  String get formattedArrival => arrivalTime;
  String get duration => '2h 30m';

  BusRoute copyWith({
    String? id,
    String? operatorName,
    String? busType,
    String? departureTime,
    String? arrivalTime,
    double? fare,
    double? rating,
    List<Map<String, double>>? routePoints,
    List<BusStop>? stops,
    bool? isAc,
    int? seatsAvailable,
  }) {
    return BusRoute(
      id: id ?? this.id,
      operatorName: operatorName ?? this.operatorName,
      busType: busType ?? this.busType,
      departureTime: departureTime ?? this.departureTime,
      arrivalTime: arrivalTime ?? this.arrivalTime,
      fare: fare ?? this.fare,
      rating: rating ?? this.rating,
      routePoints: routePoints ?? this.routePoints,
      stops: stops ?? this.stops,
      isAc: isAc ?? this.isAc,
      seatsAvailable: seatsAvailable ?? this.seatsAvailable,
    );
  }
}

class BusStop {
  final String id;
  final String name;
  final double lat;
  final double lng;
  final int sequence;
  final String? landmark;

  BusStop({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
    required this.sequence,
    this.landmark,
  });

  String get displayName => landmark != null ? '$name ($landmark)' : name;
}
