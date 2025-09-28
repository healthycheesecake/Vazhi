import 'package:flutter/foundation.dart';
import '../models/bus_route.dart';
import 'dart:math';

class BusApiService extends ChangeNotifier {
  List<BusRoute> _routes = [];
  bool _isLoading = false;
  String? _error;

  List<BusRoute> get routes => _routes;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<List<BusRoute>> searchBuses({
    required String from,
    required String to,
    DateTime? date,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 1500));
      _routes = _generateMockRoutes(from, to);
      _isLoading = false;
      notifyListeners();
      return _routes;
    } catch (e) {
      _error = 'Failed to search buses: $e';
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  List<BusRoute> _generateMockRoutes(String from, String to) {
    final random = Random();
    final operators = [
      'Kallada Travels',
      'YBM Travels',
      'KSBC Golden',
      'A1 Travels'
    ];
    final busTypes = ['Semi Sleeper', 'Sleeper', 'Seater', 'Volvo AC'];
    final times = ['07:30', '09:45', '12:15', '15:30', '18:00'];

    return List.generate(3, (index) {
      final operator = operators[random.nextInt(operators.length)];
      final busType = busTypes[random.nextInt(busTypes.length)];
      final departureTime = times[random.nextInt(times.length)];
      const arrivalTime = '10:00'; // Simplified
      final fare = 300 + (random.nextDouble() * 400).roundToDouble();

      final routePoints = List.generate(
          5,
          (i) => {
                'lat': 10.8505 + (random.nextDouble() - 0.5) * 0.1,
                'lng': 76.2711 + (random.nextDouble() - 0.5) * 0.1,
              });

      final stops = [
        BusStop(id: '1', name: from, lat: 10.0, lng: 76.2, sequence: 0),
        BusStop(id: '2', name: 'NH Bypass', lat: 10.1, lng: 76.3, sequence: 1),
        BusStop(id: '3', name: to, lat: 10.2, lng: 76.4, sequence: 2),
      ];

      return BusRoute(
        id: 'route_$index',
        operatorName: operator,
        busType: busType,
        departureTime: departureTime,
        arrivalTime: arrivalTime,
        fare: fare,
        rating: 3.5 + random.nextDouble() * 1.5,
        routePoints: routePoints,
        stops: stops,
        isAc: random.nextBool(),
        seatsAvailable: 20 + random.nextInt(20),
      );
    });
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
