import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:src/class/staticVariables.dart';
import 'package:src/screens/company_input/company_input_page.dart';
import 'package:src/screens/qrScanner/qr_scanner_controller.dart';

import '../../widgets/bottom_navbar.dart';

class QRScannerPage extends GetView<QRScannerController> {
  const QRScannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (Variables.lstHaifuJisseki.isEmpty) {
          return true;
        } else {
          Get.toNamed('/$CompanyInputPage');
          return false;
        }
      },
      child: Scaffold(
        appBar: AppBar(
            title: const Text("チラシ読取")),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                flex: 4,
                child: _buildQrView(context),
              )
            ],
          ),
        ),
        bottomNavigationBar: BottomNavBarWidget(currentPage: 1),
      ),
    );
  }

  Widget _buildQrView(BuildContext context) {
    final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
    // For this example we check how width or tall the device is and change the scanArea and overlay accordingly.
    var scanArea = (MediaQuery.of(context).size.width < 400 ||
            MediaQuery.of(context).size.height < 400)
        ? 150.0
        : 300.0;
    // To ensure the Scanner view is properly sizes after rotation
    // we need to listen for Flutter SizeChanged notification and update controller
    return QRView(
      key: qrKey,
      onQRViewCreated: controller.initializeCamera,
      overlay: QrScannerOverlayShape(
          borderColor: Colors.red,
          borderRadius: 10,
          borderLength: 30,
          borderWidth: 10,
          cutOutSize: scanArea),
      onPermissionSet: (ctrl, p) => controller.onPermissionSet(context, ctrl, p),
    );
  }
}
