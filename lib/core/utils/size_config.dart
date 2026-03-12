import 'package:flutter/material.dart';

class SizeConfig {
  static late double screenW;
  static late double screenH;
  static late double safeTop;
  static late double safeBottom;

  static void init(BuildContext context) {
    final mq = MediaQuery.of(context);
    screenW = mq.size.width;
    screenH = mq.size.height;
    safeTop = mq.padding.top;
    safeBottom = mq.padding.bottom;
  }

  static double wp(double pct) => screenW * pct / 100;
  static double hp(double pct) => screenH * pct / 100;
}