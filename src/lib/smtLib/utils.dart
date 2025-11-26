import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';

class Utils {
  static int? isInteger(String obj) {
    try {
      return int.tryParse(obj);
    } catch (ex) {
      return null;
    }
  }

  static GeoPoint? stringToGeoPoint(String data) {
    try {
      return GeoPoint(
          latitude: double.parse(data.split(",")[0]),
          longitude: double.parse(data.split(",")[1]));
    } catch (ex) {
      return null;
    }
  }

  static String geoPointToString(GeoPoint geoPoint){
    return "${geoPoint.latitude},${geoPoint.longitude}";
  }
}
