import 'package:flutter/material.dart';
import 'screens/home_screen.dart'; // Use existing home_screen.dart

void main() {
  runApp(const MNNITSmartCampusApp());
}

class MNNITSmartCampusApp extends StatelessWidget {
  const MNNITSmartCampusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MNNIT Smart Campus',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(), // Change to HomeScreen
      debugShowCheckedModeBanner: false,
    );
  }
}