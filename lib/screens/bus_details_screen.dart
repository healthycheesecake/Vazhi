import 'package:flutter/material.dart';
import '../models/bus_route.dart';

class BusDetailsScreen extends StatelessWidget {
  final BusRoute route;
  const BusDetailsScreen({super.key, required this.route});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(route.operatorName),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Route summary
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(route.stops.first.name,
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                        const Spacer(),
                        Text(route.duration),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.location_on,
                            color: Colors.green, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                            child: Text(
                                'Boarding: ${route.stops.first.displayName}')),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.location_off,
                            color: Colors.red, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                            child: Text(
                                'Drop-off: ${route.stops.last.displayName}')),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Bus details
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.schedule, color: Colors.teal),
                        const SizedBox(width: 8),
                        Text('Departure: ${route.formattedDeparture}'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.schedule, color: Colors.teal),
                        const SizedBox(width: 8),
                        Text('Arrival: ${route.formattedArrival}'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(route.isAc ? Icons.ac_unit : Icons.air,
                            color: Colors.teal),
                        const SizedBox(width: 8),
                        Text(
                            '${route.busType} • ${route.seatsAvailable} seats'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber),
                        const SizedBox(width: 8),
                        Text('Rating: ${route.rating.toStringAsFixed(1)}'),
                        const Spacer(),
                        Text(route.formattedFare,
                            style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.teal)),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Action buttons
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Navigation feature coming soon!')),
                  );
                },
                icon: const Icon(Icons.navigation),
                label: const Text('Get Directions'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Booking feature coming soon!')),
                  );
                },
                icon: const Icon(Icons.payment),
                label: Text('Book Seat - ${route.formattedFare}'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
