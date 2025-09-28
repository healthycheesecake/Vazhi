import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';
import '../models/bus_route.dart';
import '../services/bus_api_service.dart';
import '../widgets/bus_card.dart';
import 'bus_details_screen.dart';

class BusSearchScreen extends StatefulWidget {
  final String query;
  const BusSearchScreen({super.key, required this.query});

  @override
  State<BusSearchScreen> createState() => _BusSearchScreenState();
}

class _BusSearchScreenState extends State<BusSearchScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _performSearch();
    });
  }

  Future<void> _performSearch() async {
    final busService = Provider.of<BusApiService>(context, listen: false);
    await busService.searchBuses(
      from: widget.query.split(' to ')[0],
      to: widget.query.split(' to ')[1],
      date: DateTime.now(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Buses: ${widget.query}'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Consumer<BusApiService>(
        builder: (context, busService, child) {
          if (busService.isLoading) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SpinKitFadingCircle(color: Colors.teal, size: 50.0),
                  SizedBox(height: 20),
                  Text('Searching for buses...',
                      style: TextStyle(fontSize: 16)),
                ],
              ),
            );
          }

          final routes = busService.routes;

          return routes.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.bus_alert, size: 80, color: Colors.grey),
                      const SizedBox(height: 24),
                      Text('No buses found',
                          style: Theme.of(context).textTheme.headlineSmall),
                      const SizedBox(height: 8),
                      const Text('Try searching for a different route'),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: _performSearch,
                        icon: const Icon(Icons.search),
                        label: const Text('Search Again'),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: routes.length,
                  itemBuilder: (context, index) {
                    final route = routes[index];
                    return BusCard(
                      route: route,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                BusDetailsScreen(route: route),
                          ),
                        );
                      },
                    );
                  },
                );
        },
      ),
    );
  }
}
