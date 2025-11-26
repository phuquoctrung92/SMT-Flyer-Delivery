import 'package:src/class/responseBody.dart';
import 'package:src/services/api_service.dart';
import 'dart:convert' as convert;
import '../constants/server.dart';
import '../models/haifu_jisseki_model.dart';

class HaifuJissekiService {
  static Future<ResponseBody> getAllJisseki() async {
    ResponseBody result = ResponseBody();
    var url = Uri.http(Server.BASE_URL, Server.HAIFU_JISSEKI);
      result = await ApiService.GET(url);
    return result;
  }

  static Future<ResponseBody> checkJisseki(
      int haifubutsuID, String serial) async {
    ResponseBody result = ResponseBody();
    var url = Uri.http(Server.BASE_URL,
        "${Server.HAIFU_JISSEKI}${Server.GET_SERIAL}/$haifubutsuID/$serial");
    result = await ApiService.GET(url);
    return result;
  }

  static Future<ResponseBody> getHistory(String shainCD) async {
    ResponseBody result = ResponseBody();
    var url = Uri.http(Server.BASE_URL,
        "${Server.HAIFU_JISSEKI}${Server.GET_HISTORY}/$shainCD");
    result = await ApiService.GET(url);
    return result;
  }

  static Future<ResponseBody> scanData(List<HaifuJissekiModel> list) async {
    ResponseBody result = ResponseBody();
    var url =
        Uri.http(Server.BASE_URL, "${Server.HAIFU_JISSEKI}${Server.POST_SCAN}");
    var body =
        '{"list":${convert.jsonEncode(list.map((e) => e.toJson()).toList())}}';
    result = await ApiService.POST(url, body);
    return result;
  }

  static Future<ResponseBody> putUpdateHistory(HaifuJissekiModel data) async {
    ResponseBody result = ResponseBody();
    var url = Uri.http(
        Server.BASE_URL, "${Server.HAIFU_JISSEKI}${Server.PUT_UPDATE}");
    var body = convert.jsonEncode(data.toJson());
    result = await ApiService.PUT(url, body);
    return result;
  }
}
