import 'package:geolocator/geolocator.dart';

/// Shared file: changes need team approval.
/// [currentPosition] is built by work area D.
///
/// The phone's GPS position, for proof of work. Foreground only: the app
/// never tracks location in the background.
class LocationService {
  /// The current position, or null when it isn't available: permission was
  /// refused, location is switched off, or there's no fix. The proof screen
  /// should then explain to the user why it can't continue.
  ///
  /// NOT BUILT YET (work area D): always returns null until then.
  /// Steps: check `Geolocator.isLocationServiceEnabled()`, check and request
  /// permission, then return `Geolocator.getCurrentPosition()`. Catch errors
  /// and return null instead of throwing.
  Future<Position?> currentPosition() async {
    return null;
  }
}
