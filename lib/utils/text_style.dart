import 'package:flutter/material.dart';

class AppTextStyle{
  static final AppTextStyle _singleton = AppTextStyle._internal();

  factory AppTextStyle() {
    return _singleton;
  }

  AppTextStyle._internal();


  TextStyle value14(
      {
        double fontSize = 14,
        Color color = Colors.black,
        Color? backgroundColor = null,
        double lineHeight = 1.6,
        FontWeight fontWeight = FontWeight.w500,
        String fontFamily = "JetBrainsMono",
        Color stokeColor = Colors.white,
        bool hasStroke=false,
        TextDecoration? textDecoration}) {
    return TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        backgroundColor: backgroundColor,
        color: color,
        fontFamily: fontFamily,
        decoration: textDecoration,
        height: lineHeight ,
        shadows: !hasStroke?null: [
          Shadow( // bottomLeft
              offset: const Offset(-1.5, -1.5),
              color: stokeColor
          ),
          Shadow( // bottomRight
              offset: const Offset(1.5, -1.5),
              color: stokeColor
          ),
          Shadow( // topRight
              offset: const Offset(1.5, 1.5),
              color: stokeColor
          ),
          Shadow( // topLeft
              offset: const Offset(-1.5, 1.5),
              color: stokeColor
          ),
        ]
    );
  }


}