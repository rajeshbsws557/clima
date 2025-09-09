import 'package:geolocator/geolocator.dart';
import 'package:flutter/material.dart';

class Location {

  static Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }
  static Future<LocationPermission> checkAndRequestPermission() async{
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied){
      permission = await Geolocator.requestPermission();
    }
    return permission;
  }
  static Future<Position?> getCurrentLocation() async{

    try
    {
      final bool serviceEnabled = await isLocationServiceEnabled();
      if(serviceEnabled == false){
        throw Exception('Location services are disabled');
      }
      final LocationPermission permission = await checkAndRequestPermission();
      if (permission == LocationPermission.denied){
        throw Exception('Location permissions denied');
      }
      if (permission == LocationPermission.deniedForever) {
        throw Exception('Location permissions permanently denied');
      }
      final Position position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(accuracy: LocationAccuracy.low)
      );
      return position;
    }catch(e){
      debugPrint('LocationService Error: $e');
      rethrow; // Re-throw to let the caller handle the specific error
    }

  }

  static Future<String> getFormattedLocation() async {

    try {
      final Position? position = await getCurrentLocation();
      if(position != null){
        return 'Lat: ${position.latitude.toString()},'
               'Lng: ${position.longitude.toString()}';
      }
      return 'Unable to get location';
    }catch(e){
      return 'Error: ${e.toString()}';
    }

  }

}
