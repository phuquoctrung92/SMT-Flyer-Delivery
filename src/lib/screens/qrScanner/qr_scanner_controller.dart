// ignore_for_file: non_constant_identifier_names

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:src/class/staticVariables.dart';
import 'package:src/constants/message.dart';
import 'package:src/models/haifu_jisseki_model.dart';
import 'package:src/services/haifu_jisseki_service.dart';
import 'package:src/smtLib/dialog.dart';
import 'package:src/smtLib/toast.dart';
import 'package:src/smtLib/utils.dart';

import '../../class/responseBody.dart';
import '../company_input/company_input_page.dart';

class QRScannerController extends GetxController {
  Rx<QRViewController?> QRcontroller = Rx(null);
  late QRViewController initCamera;
  RxBool isLoading = false.obs;

  void onQRCodeScanned(Barcode scanData) async {
    try {
      await QRcontroller.value!.pauseCamera();
      if (scanData.code != null && scanData.code!.contains('_')) {
        var lstSplitted = scanData.code!.split('_');
        int? haifubutsu_id = Utils.isInteger(lstSplitted[0]);
        if (haifubutsu_id == null || lstSplitted[1].isBlank!) {
          await SmtDialog.show(
              "エラー", Messages.WRONG_QR_CODE_FORMAT, DialogType.ERROR);
          return;
        }
        //実績チェック
        String serial = lstSplitted[1];
        await checkJisseki(haifubutsu_id, serial);
      } else {
        await SmtDialog.show(
            "エラー", Messages.WRONG_QR_CODE_FORMAT, DialogType.ERROR);
        return;
      }
    } on Exception catch (ex) {
      await SmtDialog.show("例外", ex.toString(), DialogType.ERROR);
    } finally {
      isLoading.value = false;
      if (QRcontroller.value != null) {
        QRcontroller.value!.resumeCamera();
      }
    }
  }

  Future<void> checkJisseki(int haifubutsu_id, String serial) async {
    var isUnsend = Variables.lstUnSendJisseki
        .where((x) => x.haifubutsu_id == haifubutsu_id && x.serial == serial)
        .isNotEmpty;
    if (isUnsend) {
      await SmtDialog.show(
          "エラー", Messages.UNSEND_DATA_EXISTING, DialogType.ERROR);
      return;
    }
    var result = await HaifuJissekiService.checkJisseki(haifubutsu_id, serial);
    if (result.status == StatusCode.fail ||
        (result.status == StatusCode.success && result.data!.isEmpty)) {
      await SmtDialog.show("エラー", result.message, DialogType.ERROR);
      return;
    }
    bool isOffline = result.status == StatusCode.connection;
    //Add to local
    HaifuJissekiModel? jisseki;
    if (isOffline) {
      var temp = Variables.dat_haihu_jisseki
          .where((x) => x.haifubutsu_id == haifubutsu_id && x.serial == serial)
          .firstOrNull;
      if (temp == null) {
        var haifu_butsu = Variables.mst_haifubutsu
            .where((x) => x.id == haifubutsu_id)
            .firstOrNull;
        if (haifu_butsu != null && haifu_butsu.pattern == 2) {
          jisseki = HaifuJissekiModel(
              haifubutsu_id: haifubutsu_id,
              serial: serial,
              haifubutsu_name: haifu_butsu.name,
              haifubutsu_pattern: haifu_butsu.pattern);
        } else {
          await SmtDialog.show(
              "エラー", Messages.WRONG_QR_CODE_FORMAT, DialogType.ERROR);
          return;
        }
      } else {
        jisseki = HaifuJissekiModel.clone(temp);
      }
    } else {
      jisseki = HaifuJissekiModel.from(result.data!.first);
    }

    if (jisseki.shain_cd != null && jisseki.shain_cd!.isNotEmpty) {
      await SmtDialog.show("エラー", "シリアルは既に登録しています。", DialogType.ERROR);
      return;
    }
    var current_jisseki = Variables.lstHaifuJisseki
        .where((element) =>
            element.serial == jisseki!.serial &&
            element.haifubutsu_id == jisseki.haifubutsu_id)
        .firstOrNull;
    if (current_jisseki == null) {
      jisseki.haihu_num = 1;
      jisseki.haihu_at = DateTime.now();
      jisseki.shain_cd = Variables.shainInfo!.cd;
      if (jisseki.haifubutsu_pattern == 2) {
        jisseki.shiten_cd = Variables.shainInfo!.shiten_cd;
      }
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      jisseki.gps_bf = "${position.latitude},${position.longitude}";
      Variables.lstHaifuJisseki.add(jisseki);
    } else if (current_jisseki.haifubutsu_pattern == 2) {
      current_jisseki.haihu_num = current_jisseki.haihu_num! + 1;
    }

    bool ret = await Get.toNamed("/$CompanyInputPage");
    if (ret) {
      disposeCamera();
      Get.back();
    }
    else{
      QRcontroller.value!.resumeCamera();
    }
  }

  void initializeCamera(QRViewController? controller1) {
    debugPrint("initCamera");
    if (QRcontroller.value != null) return;
    if (controller1 != null) {
      controller1.scannedDataStream.listen((scanData) => onScanData(scanData));
      initCamera = controller1;
    } else {
      controller1 = initCamera;
    }
    QRcontroller.value = controller1;
    if (Platform.isAndroid) {
      QRcontroller.value!.resumeCamera();
    }
  }

  void onScanData(Barcode scandata) {
    if (!isLoading.value) {
      isLoading.value = true;
      onQRCodeScanned(scandata);
    }
  }

  void disposeCamera() {
    debugPrint("disposeCamera");
    if (QRcontroller.value != null) {
      QRcontroller.value!.dispose();
      QRcontroller.value = null;
      QRcontroller.close();
    }
  }

  void onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
    if (!p) {
      SmtToast.show(context, "no Permission");
    }
  }
}
