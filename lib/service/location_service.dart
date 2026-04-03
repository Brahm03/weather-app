import 'package:geolocator/geolocator.dart';

class LocationService {
  // * permission -> location
  static Future<bool> requestPermission() async {
    late LocationPermission permission;
    bool isServiceEnabled = false; // * gps

    isServiceEnabled = await Geolocator.isLocationServiceEnabled();

    if (isServiceEnabled == false) {
      return false;
    }

    permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        await Geolocator.openLocationSettings(); // * location settings
        return false;
      } else {
        return true;
      }
    } else {
      return true;
    }
  }

  static Future<Position> getUserCurrentLocation() async {
    LocationSettings locationSettings =
        LocationSettings(accuracy: LocationAccuracy.high);
    final position =
        await Geolocator.getCurrentPosition(locationSettings: locationSettings);
    return position;
  }
  // * get current location
}
