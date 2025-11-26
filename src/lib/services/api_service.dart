// ignore_for_file: non_constant_identifier_names

import 'dart:io';

import 'package:src/class/responseBody.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;

import 'package:src/constants/message.dart';

class ApiService {
  static Future<ResponseBody> GET(Uri url) async {
    try {
      var response = await http.get(url);
      return ResponseBody.fromJson(convert.jsonDecode(response.body));
    } on SocketException {
      return ResponseBody(
          status: StatusCode.connection,
          message: Messages.CONNET_TO_SERVER_FAILED);
    }
  }

  static Future<ResponseBody> POST(Uri url, String body,
      {String unicode = "utf-8"}) async {
    try {
      var response = await http.post(url,
          headers: <String, String>{
            'Content-Type': 'application/json',
          },
          body: body,
          encoding: convert.Encoding.getByName(unicode));
      return ResponseBody.fromJson(convert.jsonDecode(response.body));
    } on SocketException {
      return ResponseBody(
          status: StatusCode.connection,
          message: Messages.CONNET_TO_SERVER_FAILED);
    }
  }

  static Future<ResponseBody> PUT(Uri url, String body,
      {String unicode = "utf-8"}) async {
    try {
      var response = await http.put(url,
          headers: <String, String>{
            'Content-Type': 'application/json',
          },
          body: body,
          encoding: convert.Encoding.getByName(unicode));
      return ResponseBody.fromJson(convert.jsonDecode(response.body));
    } on SocketException {
      return ResponseBody(
          status: StatusCode.connection,
          message: Messages.CONNET_TO_SERVER_FAILED);
    }
  }
}
