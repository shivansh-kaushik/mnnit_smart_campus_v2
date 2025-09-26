import 'package:flutter/material.dart';
import 'ar_navigation_screen.dart';

class DestinationScreen extends StatelessWidget {
  const DestinationScreen({super.key});

  // Predefined campus locations
  final List<Map<String, String>> campusLocations = const [
    {'name': 'C-203 Classroom', 'building': 'C Block'},
    {'name': 'Main Library', 'building': 'Library Building'},
    {'name': 'College Canteen', 'building': 'Main Building'},
    {'name': 'Auditorium', 'building': 'Auditorium Complex'},
    {'name': 'Sports Complex', 'building': 'Sports Center'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Destination'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: campusLocations.length,
        itemBuilder: (context, index) {
          final location = campusLocations[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.location_on, color: Colors.blue),
              title: Text(
                location['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(location['building']!),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ARNavigationScreen(
                      destinationName: location['name']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}