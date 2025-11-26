import 'package:badges/badges.dart' as badges;
import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:src/class/staticVariables.dart';
import 'package:src/screens/history/history_page.dart';
import 'package:src/screens/qrScanner/qr_scanner_page.dart';
import 'package:src/screens/unsent/unsent_page.dart';

// ignore: must_be_immutable
class BottomNavBarWidget extends StatefulWidget {
  final int currentPage;
  int? miSoShin;
  BottomNavBarWidget({super.key, required this.currentPage, this.miSoShin}) {
    miSoShin = miSoShin ?? Variables.lstUnSendJisseki.length;
  }
  @override
  State<StatefulWidget> createState() => BottomNavBarState();
}

class BottomNavBarState extends State<BottomNavBarWidget> {
  @override
  Widget build(BuildContext context) {
    return ConvexAppBar(
      style: TabStyle.fixedCircle,
      items: [
        TabItem(
            icon: Variables.lstUnSendJisseki.isNotEmpty
                ? badges.Badge(
                    position: badges.BadgePosition.topEnd(top: -10, end: -20),
                    badgeStyle:
                        const badges.BadgeStyle(padding: EdgeInsets.all(5)),
                    badgeContent: Text(
                      widget.miSoShin.toString(),
                      style: const TextStyle(color: Colors.white),
                    ),
                    child: Icon(
                      Icons.wifi_off_outlined,
                      color: widget.currentPage == 0
                          ? Colors.white
                          : Colors.grey[350],
                    ),
                  )
                : Icons.wifi_off_outlined,
            title: "未送信データ"),
        const TabItem(icon: Icons.qr_code_2_rounded, title: "配布完了"),
        const TabItem(icon: Icons.list, title: "履歴"),
      ],
      initialActiveIndex: widget.currentPage,
      onTap: (index) async {
        if (index != widget.currentPage) {
          switch (index) {
            case 0: //未送信
              if (widget.currentPage == -1) {
                await Get.toNamed('/$UnSentPage');
              } else {
                await Get.offAndToNamed('/$UnSentPage');
              }
              break;
            case 1: //スキャンナー
              if (widget.currentPage == -1) {
                await Get.toNamed('/$QRScannerPage');
              } else {
                await Get.offAndToNamed('/$QRScannerPage');
              }
              break;
            case 2: //履歴
              if (widget.currentPage == -1) {
                await Get.toNamed('/$HistoryPage');
              } else {
                await Get.offAndToNamed('/$HistoryPage');
              }
              break;
          }
          if (widget.currentPage == -1) {
            setState(() {
              widget.miSoShin = Variables.lstUnSendJisseki.length;
            });
          }
        }
      },
    );
  }
}
