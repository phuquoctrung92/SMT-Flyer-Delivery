import 'package:flutter/material.dart';
import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';
import 'package:get/get.dart';
import 'package:src/screens/main/main_controller.dart';
import 'package:src/widgets/bottom_navbar.dart';
import 'package:src/widgets/map_widget.dart';

// ignore: must_be_immutable
class MainPage extends GetView<MainController> {
  int? mode;
  GeoPoint? location;

  MainPage({this.mode = 0, this.location, super.key});

  @override
  Widget build(BuildContext context) {
    if (Get.arguments != null) {
      String params = Get.arguments as String;
      if (params.contains(",")) {
        mode = int.parse(params.split(",")[0]);
        location = GeoPoint(
            latitude: double.parse(params.split(",")[1]),
            longitude: double.parse(params.split(",")[2]));
      } else {
        mode = int.parse(params);
      }
    }
    return WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.blue,
              elevation: 0.0,
              toolbarHeight: 0,
            ),
            body: SafeArea(
              child: MapWidget(mode: mode, initLocation: location),
            ),
            bottomNavigationBar:
                mode == 0 ? BottomNavBarWidget(currentPage: -1) : null));
  }
}
