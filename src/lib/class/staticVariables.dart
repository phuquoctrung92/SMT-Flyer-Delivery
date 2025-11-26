// ignore_for_file: non_constant_identifier_names

import 'package:src/class/shared_pref.dart';
import 'package:src/models/haifu_butsu_model.dart';
import 'package:src/models/haifu_jisseki_model.dart';
import 'package:src/models/shain_model.dart';
import 'package:src/services/haifu_butsu_service.dart';
import 'package:src/services/haifu_jisseki_service.dart';
import 'dart:convert' as convert;
class Variables {
  static ShainModel? shainInfo;
  static List<HaifuJissekiModel> lstHaifuJisseki = [];
  static List<HaifuJissekiModel> dat_haihu_jisseki = []; //Offline用
  static List<HaifuButsuModel> mst_haifubutsu = []; //Offline用
  static List<HaifuJissekiModel> lstUnSendJisseki = [];

  static void getOfflineData() async {
    var result = await HaifuJissekiService.getAllJisseki();
    Variables.dat_haihu_jisseki = HaifuJissekiModel.jsonToList(result.data);
    result = await HaifuButsuService.getAllHaifuButsu();
    Variables.mst_haifubutsu = HaifuButsuModel.jsonToList(result.data);
  }

  static void getUnsendData() async {
    final json_UnsendData = await SharedPref.readObject("datUnsend");
    if(json_UnsendData != null){
      lstUnSendJisseki = HaifuJissekiModel.jsonToList(convert.jsonDecode(json_UnsendData));
    }
  }

  static Future<void> saveUnsendData() async {
    String json_UnsendData = convert.jsonEncode(lstUnSendJisseki.map((e) => e.toJson()).toList());
    await SharedPref.saveObject("datUnsend", json_UnsendData);
  }
}
