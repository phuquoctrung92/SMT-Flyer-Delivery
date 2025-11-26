import 'package:flutter/material.dart';

class Screen{
  static width(BuildContext context, int? percent)
  {
    var result = MediaQuery.of(context).size.width;
    if(percent != null)
    {
      result = result * percent / 100;
    }
    return result;
  }

  static height(BuildContext context, int? percent)
  {
    var result = MediaQuery.of(context).size.height;
    if(percent != null)
    {
      result = result * percent / 100;
    }
    return result;
  }
}