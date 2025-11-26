enum StatusCode { success, fail, connection }

class ResponseBody {
  StatusCode status;
  List<dynamic>? data;
  String message;

  ResponseBody({this.status = StatusCode.success, this.data, this.message = ""});

  factory ResponseBody.fromJson(Map<String, dynamic> json) {
    return ResponseBody(
        status:
            json['status_code'] == 200 ? StatusCode.success : StatusCode.fail,
        data: json['data'],
        message: json['message']);
  }
}
