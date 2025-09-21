import 'package:flutter/material.dart';

class WindowItemData {
  final String id;
  // final String appName;
  final double x;
  final double y;
  final double w;
  final double h;
  final bool isMaximized;
  final bool isMinimized;
  final bool animate;
  final bool closing;
  final GlobalKey globalKey;

  WindowItemData({
    required this.id,
    // required this.appName,
    required this.x,
    required this.y,
    required this.w,
    required this.h,
    this.isMaximized = false,
    this.isMinimized = false,
    this.animate = false,
    this.closing = false,
    required this.globalKey,
  });

  WindowItemData copyWith({
    String? id,
    String? appName,
    double? x,
    double? y,
    double? w,
    double? h,
    bool? isMaximized,
    bool? isMinimized,
    bool? animate,
    bool? closing,
    GlobalKey? globalKey,
  }) {
    return WindowItemData(
      id: id ?? this.id,
      // appName: appName ?? this.appName,
      x: x ?? this.x,
      y: y ?? this.y,
      w: w ?? this.w,
      h: h ?? this.h,
      isMaximized: isMaximized ?? this.isMaximized,
      isMinimized: isMinimized ?? this.isMinimized,
      animate: animate ?? this.animate,
      closing: closing ?? this.closing,
      globalKey: globalKey ?? this.globalKey,
    );
  }
}
