// ignore_for_file: constant_identifier_names

class Server {
  //Dev Environment
  // static const String BASE_URL = "10.1.1.102:81";
  // static const String LOGIN = "/api/login";
  // static const String HAIFU_JISSEKI = "/api/haifujisseki";
  // static const String HAIFU_BUTSU = "/api/haifubutsu";

  //Test Environment
  static const String BASE_URL = "apptest.media-tec.jp";
  static const String LOGIN = "/flyers/api/login";
  static const String HAIFU_JISSEKI = "/flyers/api/haifujisseki";
  static const String HAIFU_BUTSU = "/flyers/api/haifubutsu";

  static const String GET_SERIAL = "/getbyserial";
  static const String GET_HISTORY = "/getbyusercd";
  static const String POST_SCAN = "/scan";
  static const String PUT_UPDATE = "/update";
}
