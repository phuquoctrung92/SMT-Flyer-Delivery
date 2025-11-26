// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';

enum DialogResult { OK, CANCEL }

enum DialogType { INFO, ERROR, QUESTION, SUCCESS }

class SmtDialog {
  static Future<DialogResult> show(
      String? title, String msg, DialogType type) async {
    DialogResult result = DialogResult.CANCEL;

    if (type == DialogType.QUESTION) {
      result = await _question_dialog(title, msg, type);
    } else {
      result = await _dialog(title, msg, type);
    }
    return result;
  }

  // ignore: non_constant_identifier_names
  static Future<DialogResult> _question_dialog(
      String? title, String msg, DialogType type) async {
    DialogResult result = DialogResult.CANCEL;
    await Get.dialog(AlertDialog(
        //backgroundColor: type == DialogType.ERROR ? Colors.red.shade300 : (type == DialogType.INFO ? Colors.grey.shade300 : (type == DialogType.QUESTION ? Colors.amber.shade300 : Colors.green.shade200)),
        title: Container(
          height: 42,
          color: Colors.amber.shade300,
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 24),
          child: Text(title!),
        ),
        titlePadding: const EdgeInsets.all(0),
        content: Text(msg),
        actions: [
          TextButton(
              onPressed: () {
                navigator!.pop();
              },
              child: const Text("いいえ")),
          TextButton(
              onPressed: () {
                result = DialogResult.OK;
                navigator!.pop();
              },
              child: const Text("はい")),
        ]));
    return result;
  }

  static Future<DialogResult> _dialog(
      String? title, String msg, DialogType type) async {
    await Get.dialog(AlertDialog(
        title: Container(
          height: 42,
          color: type == DialogType.ERROR
              ? Colors.red.shade300
              : (type == DialogType.INFO
                  ? Colors.grey.shade300
                  : Colors.green.shade200),
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 24),
          child: Text(title!),
        ),
        titlePadding: const EdgeInsets.all(0),
        content: Text(msg),
        actions: [
          TextButton(
              onPressed: () {
                navigator!.pop();
              },
              child: const Text("はい")),
        ]));
    return DialogResult.OK;
  }
}
