import 'package:flutter/material.dart';

class DestinationSelectionScreen extends StatelessWidget {
  const DestinationSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Destination')),
      body: const Center(child: Text('Destination Selection Screen')),
    );
  }
}