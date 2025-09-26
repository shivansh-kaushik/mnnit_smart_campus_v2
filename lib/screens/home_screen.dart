import 'package:flutter/material.dart';
import 'package:mnnit_smart_campus/screens/ar_navigation_screen.dart';
import 'package:mnnit_smart_campus/screens/destination_selection_screen.dart';
import 'package:mnnit_smart_campus/constants/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MNNIT Smart Campus'),
        centerTitle: true,
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Logo placeholder
            Container(
              height: 150,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.school, size: 80, color: Colors.blue),
            ),
            const SizedBox(height: 30),
            const Text(
              'Welcome to MNNIT Smart Campus',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              'Navigate your campus easily',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                // Simple navigation without permissions
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ARNavigationScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: AppColors.primary,
              ),
              child: const Text(
                'Start Navigation',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () {
                // Navigate to campus map
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DestinationSelectionScreen(),
                  ),
                );
              },
              child: const Text('Campus Map'),
            ),
          ],
        ),
      ),
    );
  }
}