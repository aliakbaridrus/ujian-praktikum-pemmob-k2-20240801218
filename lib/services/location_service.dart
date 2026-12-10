import 'package:geolocator/geolocator.dart';

class LocationService {
  static const double fallbackLat = -6.1754;
  static const double fallbackLng = 106.8272;

  Future<Map<String, double>> getCurrentCoordinates() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return {'latitude': fallbackLat, 'longitude': fallbackLng};
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return {'latitude': fallbackLat, 'longitude': fallbackLng};
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return {'latitude': fallbackLat, 'longitude': fallbackLng};
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 5),
        ),
      );
      return {
        'latitude': position.latitude,
        'longitude': position.longitude,
      };
    } catch (_) {
      return {'latitude': fallbackLat, 'longitude': fallbackLng};
    }
  }
}
