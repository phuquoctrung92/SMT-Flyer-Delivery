import 'package:flutter/material.dart';

class SmtToast{
  static show(BuildContext context, String msg)
  {
    ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(msg)));
  }
}