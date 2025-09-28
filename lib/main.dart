import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart'; // ← ADD THIS LINE
import 'services/bus_api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BusApiService()),
      ],
      child: MaterialApp(
        title: 'Kerala Bus Navigator',
        theme: ThemeData(
          primarySwatch: Colors.teal,
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.grey[50],
        ),
        home: const HomeScreen(), // ← NOW USES REAL HOME SCREEN
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
