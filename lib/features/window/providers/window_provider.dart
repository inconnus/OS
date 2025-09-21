import 'package:flutter/material.dart';
import 'package:os/features/window/models/window_data_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ulid/ulid.dart';
part 'window_provider.g.dart';


@riverpod
class Window extends _$Window {
  @override
  List<WindowData> build() {
    return [];
  }

  void addWindow(String appName, GlobalKey iconKey) {
    state = [...state, WindowData(id: Ulid().toString(), appName: appName, iconKey: iconKey)];
    // state = [...state, WindowData(id: Ulid().toString(), appName: appName, x: 100, y: 100, w: 550, h: 400)];
  }

  void removeWindow(String id) {
    state = state.where((w) => w.id != id).toList();
  }

  void bringToFront(String id) {
    state = [...state.where((w) => w.id != id), state.firstWhere((w) => w.id == id)];
  }

  // void moveWindow(WindowData window, double x, double y) {
  //   state = state.map((w) => w.id == window.id ? w.copyWith(x: x, y: y) : w).toList();
  // }
}
