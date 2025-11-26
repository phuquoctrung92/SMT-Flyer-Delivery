import 'package:flutter/material.dart';
import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';
import 'package:get/get.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:src/constants/message.dart';
import 'dart:io';

class MapWidget extends StatefulWidget {
  final int? mode; //0: preview, 1: confirm, 2: edit
  final GeoPoint? initLocation;
  const MapWidget({super.key, this.mode, this.initLocation});

  @override
  State<StatefulWidget> createState() {
    return MapWidgetState();
  }
}

class MapWidgetState extends State<MapWidget> {
  late MapController controller;
  ValueNotifier<bool> showFab = ValueNotifier(true);
  ValueNotifier<bool> trackingNotifier = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    if (widget.mode == 0) {
      controller = MapController.withUserPosition(
          trackUserLocation: const UserTrackingOption());
    } else {
      controller =
          MapController.withPosition(initPosition: widget.initLocation!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          OSMFlutter(
            controller: controller,
            osmOption: OSMOption(
              zoomOption: const ZoomOption(
                  initZoom: 17,
                  minZoomLevel: 3,
                  maxZoomLevel: 19,
                  stepZoom: 1.0),
              userLocationMarker: UserLocationMaker(
                  personMarker: MarkerIcon(
                    icon: Icon(
                      widget.mode == 0
                          ? Icons.navigation_rounded
                          : Icons.location_on,
                      color: Colors.blue,
                      size: Platform.isAndroid ? 100 : 56,
                    ),
                  ),
                  directionArrowMarker: MarkerIcon(
                    icon: Icon(
                      Icons.navigation_rounded,
                      size: Platform.isAndroid ? 100 : 56,
                      color: Colors.blue,
                    ),
                  )),
              showContributorBadgeForOSM: true,
              showDefaultInfoWindow: false,
            ),
            mapIsLoading: const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  Text(Messages.MAP_IS_LOADING),
                ],
              ),
            ),
            onMapIsReady: (isReady) async {
              await mapIsReady(isReady);
            },
            onLocationChanged: (myLocation) {
              debugPrint('user location :$myLocation');
            },
            onGeoPointClicked: (geoPoint) {},
          ),
        ],
      ),
      floatingActionButtonLocation:
          widget.mode == 0 ? null : FloatingActionButtonLocation.centerFloat,
      floatingActionButton: widget.mode != 0
          ? Container(
              margin: const EdgeInsets.only(bottom: 30),
              height: 50,
              width: 250,
              child: ElevatedButton(
                  onPressed: () {
                    Get.back();
                  },
                  style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.all<Color>(Colors.blue),
                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                          RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)))),
                  child: const Center(
                    child: Text(
                      "戻る",
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                  )),
            )
          : ValueListenableBuilder<bool>(
              valueListenable: showFab,
              builder: (ctx, isShow, child) {
                if (!isShow) {
                  return const SizedBox.shrink();
                }
                return child!;
              },
              child: PointerInterceptor(
                child: FloatingActionButton(
                  onPressed: () async {
                    if (!trackingNotifier.value) {
                      await controller.disabledTracking();
                      await controller.enableTracking(
                        enableStopFollow: true,
                        disableUserMarkerRotation: false,
                      );
                    }
                  },
                  child: ValueListenableBuilder<bool>(
                    valueListenable: trackingNotifier,
                    builder: (ctx, isTracking, _) {
                      if (isTracking) {
                        return const Icon(Icons.gps_off_sharp);
                      }
                      return const Icon(Icons.my_location);
                    },
                  ),
                ),
              ),
            ),
    );
  }

  Future<void> mapIsReady(bool isReady) async {
    if (isReady) {
      await mapIsInitialized();
      if (widget.mode == 0) {
        if (Platform.isAndroid) {
          await controller.currentLocation();
        }
        await controller.enableTracking(
          enableStopFollow: true,
          disableUserMarkerRotation: false,
        );
      } else {
        controller.addMarker(widget.initLocation!,
            markerIcon: const MarkerIcon(
              icon: Icon(
                Icons.location_pin,
                size: 50,
                color: Colors.red,
              ),
            ),
            iconAnchor: IconAnchor(anchor: Anchor.top));
      }
      debugPrint("map is ready");
    }
  }

  Future<void> mapIsInitialized() async {
    await controller.setZoom(zoomLevel: 17); //Initzoom (max: 19)
  }
}
