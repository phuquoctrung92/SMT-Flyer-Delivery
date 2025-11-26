import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:src/class/staticVariables.dart';
import 'package:src/constants/message.dart';
import 'package:src/models/haifu_jisseki_model.dart';

import '../../class/responseBody.dart';
import '../../services/haifu_jisseki_service.dart';
import '../../smtLib/dialog.dart';

class CompanyInputController extends GetxController {
  final Rx<String> companyName = Rx("");
  final Rx<List<HaifuJissekiModel>> lstHaifu = Rx([]);
  final RxBool onLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    lstHaifu.value.clear();
    lstHaifu.value.addAll(Variables.lstHaifuJisseki);

    var firstHaifu = Variables.lstHaifuJisseki.firstOrNull;
    companyName.value =
        firstHaifu!.company_name == null ? "" : firstHaifu.company_name!;
  }

  void postScanData() async {
    try {
      onLoading.value = true;
      if (Variables.lstHaifuJisseki.isEmpty) {
        await SmtDialog.show("エラー", "チラシのQRコードをスキャンしてください。", DialogType.ERROR);
        return;
      }
      if (companyName.value.trim().isEmpty) {
        await SmtDialog.show("エラー", "企業名を入力してください。", DialogType.ERROR);
        return;
      }
      for (var element in Variables.lstHaifuJisseki) {
        element.company_name = companyName.value;
      }
      var result =
          await HaifuJissekiService.scanData(Variables.lstHaifuJisseki);
      if (result.status == StatusCode.success) {
        Variables.lstHaifuJisseki.clear();
        await SmtDialog.show("成功", result.message, DialogType.SUCCESS);
        Variables.getOfflineData();
        Get.back(result: true);
      }
      else if (result.status == StatusCode.connection) {
        var dlgResult = await SmtDialog.show(
            "警告", Messages.SAVE_TO_UNSEND_DATA, DialogType.QUESTION);
        if (dlgResult == DialogResult.OK) {
          Variables.lstUnSendJisseki.addAll(Variables.lstHaifuJisseki);
          await Variables.saveUnsendData();
          Variables.lstHaifuJisseki.clear();
          await SmtDialog.show("成功", "未送信データに保存しました。", DialogType.SUCCESS);
          Get.back(result: true);
        }
      } else {
        await SmtDialog.show("エラー", result.message, DialogType.ERROR);
      }
    } catch (ex) {
      await SmtDialog.show("例外", ex.toString(), DialogType.ERROR);
    } finally {
      onLoading.value = false;
    }
  }

  List<Widget> checkHaifu(HaifuJissekiModel haifu) {
    List<Widget> result = [];
    if (haifu.haifubutsu_id == 2) {
      result.add(GestureDetector(
        child: const Icon(
          Icons.arrow_left,
          size: 40,
          color: Colors.blue,
        ),
        onTap: () {
          if (haifu.haihu_num! > 1) {
            haifu.haihu_num = haifu.obs.value.haihu_num! - 1;
          }
          lstHaifu.refresh();
        },
      ));
    } else {
      result.add(const SizedBox(
        width: 40,
      ));
    }
    result.add(Text(
      haifu.haihu_num!.toString(),
      style: const TextStyle(fontSize: 24),
    ));
    if (haifu.haifubutsu_id == 2) {
      result.add(GestureDetector(
        child: const Icon(
          Icons.arrow_right,
          size: 40,
          color: Colors.blue,
        ),
        onTap: () {
          haifu.haihu_num = haifu.haihu_num! + 1;
          lstHaifu.refresh();
        },
      ));
    } else {
      result.add(const SizedBox(
        width: 40,
      ));
    }
    return result;
  }

  void delRow(int index) async {
    var result = await SmtDialog.show("削除",
        "${lstHaifu.value[index].serial}を削除します。よろしいですか？", DialogType.QUESTION);
    if (result == DialogResult.OK) {
      Variables.lstHaifuJisseki.removeWhere((element) =>
          element.serial == lstHaifu.value[index].serial &&
          element.haifubutsu_id == lstHaifu.value[index].haifubutsu_id);
      lstHaifu.value.removeWhere((element) =>
          element.serial == lstHaifu.value[index].serial &&
          element.haifubutsu_id == lstHaifu.value[index].haifubutsu_id);
      lstHaifu.refresh();
    }
  }
}
