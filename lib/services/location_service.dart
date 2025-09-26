import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mnnit_smart_campus/models/user_location.dart';

class LocationService with ChangeNotifier {
  Position? _currentPosition;
  Stream<Position>? _positionStream;
  bool _isListening = false;

  Position? get currentPosition => _currentPosition;
  bool get isListening => _isListening;

  Future<bool> checkPermissions() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  Future<void> startLocationUpdates() async {
    final hasPermission = await checkPermissions();
    if (!hasPermission) return;

    _positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 1,
      ),
    );

    _positionStream?.listen((Position position) {
      _currentPosition = position;
      notifyListeners();
    });

    _isListening = true;
    notifyListeners();
  }

  Future<void> stopLocationUpdates() async {
    _isListening = false;
    notifyListeners();
  }

  Future<Position?> getCurrentLocation() async {
    final hasPermission = await checkPermissions();
    if (!hasPermission) return null;

    try {
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.bestForNavigation,
      );
    } catch (e) {
      return null;
    }
  }

  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    return Geolocator.distanceBetween(lat1, lon1, lat2, lon2);
  }
}