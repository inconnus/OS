import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:os/features/window/models/window_data_model.dart';
import 'package:os/features/window/models/window_item_data_model.dart';
import 'package:os/features/window/providers/window_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'window_item_provider.g.dart';

@riverpod
class WindowItem extends _$WindowItem {
  @override
  WindowItemData build(String id) {
    return WindowItemData(id: id, x: 100, y: 100, w: 550, h: 400, globalKey: GlobalKey());
  }

  void closeWindow() {
    state = state.copyWith(closing: true);
    Future.delayed(Duration(milliseconds: 200), () {
      ref.read(windowProvider.notifier).removeWindow(state.id);
    });
  }

  void moveWindow(double x, double y) {
    state = state.copyWith(x: state.x + x, y: state.y + y);
  }

  void maximizeWindow() {
    state = state.copyWith(isMaximized: !state.isMaximized, animate: true);
    Future.delayed(Duration(milliseconds: 200), () {
      state = state.copyWith(animate: false);
    });
  }

  void minimizeWindow() {
    state = state.copyWith(isMinimized: !state.isMinimized, animate: true);
    Future.delayed(Duration(milliseconds: 200), () {
      state = state.copyWith(animate: false);
    });
  }

  void resizeWindow(double? w, double? h) {
    state = state.copyWith(w: (state.w + (w ?? 0)).clamp(500, double.infinity), h: (state.h + (h ?? 0)).clamp(300, double.infinity));
  }

  // void addWindow(String appName) {
  //   state = [...state, WindowData(id: Ulid().toString(), appName: appName, x: 100, y: 100, w: 550, h: 400)];
  // }

  // void removeWindow(WindowData window) {
  //   state = state.where((w) => w.id != window.id).toList();
  // }

  // void bringToFront(WindowData window) {
  //   state = [...state.where((w) => w.id != window.id), window];
  // }

  // void moveWindow(WindowData window, double x, double y) {
  //   state = state.map((w) => w.id == window.id ? w.copyWith(x: x, y: y) : w).toList();
  // }
}
