import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:src/class/responseBody.dart';
import 'package:src/class/staticVariables.dart';
import 'package:src/models/haifu_jisseki_model.dart';
import 'package:src/services/haifu_jisseki_service.dart';
import 'package:src/smtLib/dialog.dart';
import 'package:src/widgets/jisseki_update_widget.dart';

class HistoryController extends GetxController {
  final Rx<List<HaifuJissekiModel>> lstHaifu = Rx([]);

  @override
  void onInit() async {
    super.onInit();
    await getHistory();
  }


  Future<void> getHistory() async {
    try {
      var result =
          await HaifuJissekiService.getHistory(Variables.shainInfo!.cd);
      if (result.status == StatusCode.success) {
        lstHaifu.value = HaifuJissekiModel.jsonToList(result.data);
        lstHaifu.refresh();
      } else {
        await SmtDialog.show("エラー", result.message, DialogType.ERROR);
      }
    } on Exception catch (ex) {
      await SmtDialog.show("例外", ex.toString(), DialogType.ERROR);
    }
  }

  Future<void> updateHistory(
      BuildContext context, int id, String serial) async {
    try {
      var jisseki = lstHaifu.value
          .where((element) =>
              element.haifubutsu_id == id && element.serial == serial)
          .single;
      var dlgResult = await JissekiUpdate.show(
          context, jisseki.company_name!, jisseki.gps_af ?? jisseki.gps_bf!);

      if (dlgResult.dlgResult == DialogResult.OK) {
        String? tempGPSBF = jisseki.gps_bf;
        String? tempGPSAF = jisseki.gps_af;
        String? tempComName = jisseki.company_name;

        if (jisseki.gps_bf != dlgResult.gps) {
          jisseki.gps_af = dlgResult.gps;
        }
        jisseki.company_name = dlgResult.compName;

        var result = await HaifuJissekiService.putUpdateHistory(jisseki);
        if (result.status == StatusCode.success) {
          lstHaifu.refresh();
          await SmtDialog.show("成功", result.message, DialogType.SUCCESS);
        } else {
          jisseki.gps_bf = tempGPSBF;
          jisseki.gps_af = tempGPSAF;
          jisseki.company_name = tempComName;
          lstHaifu.refresh();
          await SmtDialog.show("エラー", result.message, DialogType.ERROR);
        }
      }
    } on Exception catch (ex) {
      await SmtDialog.show("例外", ex.toString(), DialogType.ERROR);
    }
  }
}
