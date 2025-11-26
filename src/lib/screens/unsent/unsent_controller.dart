import 'package:get/get.dart';
import 'package:src/class/responseBody.dart';
import 'package:src/class/staticVariables.dart';
import 'package:src/models/haifu_jisseki_model.dart';
import 'package:src/services/haifu_jisseki_service.dart';
import 'package:src/smtLib/dialog.dart';

class UnsendHaifuJissekiModel {
  bool isLoading = false;
  bool isDone = false;
  HaifuJissekiModel data;

  UnsendHaifuJissekiModel({required this.data});
}

class UnSentController extends GetxController {
  final Rx<List<UnsendHaifuJissekiModel>> lstHaifu = Rx([]);

  @override
  void onInit() {
    super.onInit();
    lstHaifu.value.clear();
    lstHaifu.value.addAll(convert(Variables.lstUnSendJisseki));
  }

  void delRow(int index) async {
    var result = await SmtDialog.show(
        "削除",
        "${lstHaifu.value[index].data.serial}を削除します。よろしいですか？",
        DialogType.QUESTION);
    if (result == DialogResult.OK) {
      Variables.lstUnSendJisseki.removeWhere((element) =>
          element.serial == lstHaifu.value[index].data.serial &&
          element.haifubutsu_id == lstHaifu.value[index].data.haifubutsu_id);
      Variables.saveUnsendData();
      lstHaifu.value.removeWhere((element) =>
          element.data.serial == lstHaifu.value[index].data.serial &&
          element.data.haifubutsu_id ==
              lstHaifu.value[index].data.haifubutsu_id);
      lstHaifu.refresh();
    }
  }

  void onReSend(int index) async {
    try {
      lstHaifu.value[index].isLoading = true;
      lstHaifu.refresh();
      var result = await HaifuJissekiService.checkJisseki(
          lstHaifu.value[index].data.haifubutsu_id,
          lstHaifu.value[index].data.serial);
      if (result.status != StatusCode.success) {
        await SmtDialog.show("エラー", result.message, DialogType.ERROR);
        return;
      }

      if (result.status == StatusCode.success) {
        final jisseki = HaifuJissekiModel.from(result.data!.first);
        if (jisseki.shain_cd != null && jisseki.shain_cd!.isNotEmpty) {
          await SmtDialog.show("エラー", "シリアルは既に登録しています。", DialogType.ERROR);
          return;
        }
      }

      result = await HaifuJissekiService.scanData([lstHaifu.value[index].data]);
      if (result.status == StatusCode.success) {
        lstHaifu.value[index].isDone = true;
        Variables.lstUnSendJisseki.removeWhere((element) =>
            element.serial == lstHaifu.value[index].data.serial &&
            element.haifubutsu_id == lstHaifu.value[index].data.haifubutsu_id);
        Variables.getOfflineData();
        Variables.saveUnsendData();
      } else {
        await SmtDialog.show("エラー", result.message, DialogType.ERROR);
      }
    } catch (ex) {
      await SmtDialog.show("例外", ex.toString(), DialogType.ERROR);
    } finally {
      lstHaifu.value[index].isLoading = false;
      lstHaifu.refresh();
    }
  }

  List<UnsendHaifuJissekiModel> convert(List<HaifuJissekiModel> lstData) {
    List<UnsendHaifuJissekiModel> result = [];
    for (var element in lstData) {
      result.add(UnsendHaifuJissekiModel(data: element));
    }
    return result;
  }
}
