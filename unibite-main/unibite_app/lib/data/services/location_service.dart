import 'package:geolocator/geolocator.dart';

import '../../domain/models/geo_point.dart';

class LocationService {
  Future<GeoPoint?> currentLocation() async {
    if (!await Geolocator.isLocationServiceEnabled()) return null;

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return null;
    }

    final p = await Geolocator.getCurrentPosition();
    return GeoPoint(latitude: p.latitude, longitude: p.longitude);
  }
}
