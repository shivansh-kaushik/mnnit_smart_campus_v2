import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mnnit_smart_campus/models/destination.dart';

class DestinationService with ChangeNotifier {
  Destination? _currentDestination;
  List<Destination> _recentDestinations = [];

  Destination? get currentDestination => _currentDestination;
  List<Destination> get recentDestinations => _recentDestinations;

  DestinationService() {
    _loadRecentDestinations();
  }

  Future<void> setDestination(Destination destination) async {
    _currentDestination = destination;

    // Add to recent destinations
    if (!_recentDestinations.any((d) => d.id == destination.id)) {
      _recentDestinations.insert(0, destination);
      if (_recentDestinations.length > 5) {
        _recentDestinations = _recentDestinations.sublist(0, 5);
      }
      await _saveRecentDestinations();
    }

    notifyListeners();
  }

  void clearDestination() {
    _currentDestination = null;
    notifyListeners();
  }

  Future<void> _loadRecentDestinations() async {
    final prefs = await SharedPreferences.getInstance();
    final destinationsJson = prefs.getStringList('recent_destinations') ?? [];

    _recentDestinations = destinationsJson
        .map((json) => Destination.fromJson(json))
        .whereType<Destination>()
        .toList();

    notifyListeners();
  }

  Future<void> _saveRecentDestinations() async {
    final prefs = await SharedPreferences.getInstance();
    final destinationsJson = _recentDestinations
        .map((destination) => destination.toJson())
        .toList();

    await prefs.setStringList('recent_destinations', destinationsJson);
  }

  // Predefined campus locations
  final List<Destination> campusLocations = [
    Destination(
      id: '1',
      name: 'C-203 Classroom',
      latitude: 25.4921,
      longitude: 81.8639,
      building: 'C Block',
      floor: 'Second Floor',
    ),
    Destination(
      id: '2',
      name: 'Main Library',
      latitude: 25.4928,
      longitude: 81.8635,
      building: 'Library',
      floor: 'Ground Floor',
    ),
    Destination(
      id: '3',
      name: 'Canteen',
      latitude: 25.4925,
      longitude: 81.8642,
      building: 'Main Building',
      floor: 'Ground Floor',
    ),
    Destination(
      id: '4',
      name: 'Auditorium',
      latitude: 25.4930,
      longitude: 81.8640,
      building: 'Auditorium',
      floor: 'Ground Floor',
    ),
    Destination(
      id: '5',
      name: 'Sports Complex',
      latitude: 25.4915,
      longitude: 81.8625,
      building: 'Sports Complex',
      floor: 'Ground Floor',
    ),
  ];
}