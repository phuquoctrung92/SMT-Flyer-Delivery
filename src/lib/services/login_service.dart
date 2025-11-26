import 'package:src/class/responseBody.dart';
import 'package:src/services/api_service.dart';
import '../constants/server.dart';

class LoginService {
  static Future<ResponseBody> login(String shainCD) async {
    ResponseBody result = ResponseBody();
    var url = Uri.http(Server.BASE_URL, "${Server.LOGIN}/$shainCD");
    result = await ApiService.GET(url);
    return result;
  }
}
