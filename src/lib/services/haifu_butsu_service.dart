import 'package:src/class/responseBody.dart';
import 'package:src/services/api_service.dart';
import '../constants/server.dart';

class HaifuButsuService {
  static Future<ResponseBody> getAllHaifuButsu() async {
    ResponseBody result = ResponseBody();
    var url = Uri.http(Server.BASE_URL, Server.HAIFU_BUTSU);
      result = await ApiService.GET(url);
    return result;
  }
}
