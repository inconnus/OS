import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:os/features/window/presentation/window_item.dart';
import 'package:os/features/window/providers/window_provider.dart';

class WindowManger extends ConsumerStatefulWidget {
  const WindowManger({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _WindowMangerState();
}

class _WindowMangerState extends ConsumerState<WindowManger> {
  final List<StreamSubscription> _subscriptions = [];
  // List<WindowData> windows = [
  //   WindowData(id: 1, x: 50, y: 100, w: 550, h: 400, color: Colors.blue, isMaximized: false),
  //   // WindowData(id: 2, x: 150, y: 200, w: 550, h: 400, color: Colors.green, isMaximized: false),
  //   // WindowData(id: 3, x: 250, y: 300, w: 550, h: 400, color: Colors.red, isMaximized: false),
  // ];

  // void bringToFront(WindowData w) {
  //   // setState(() {
  //   //   windows.remove(w);
  //   //   windows.add(w);
  //   // });
  // }

  @override
  Widget build(BuildContext context) {
    final windows = ref.watch(windowProvider);
    return SizedBox(
      height: double.infinity,
      child: Stack(
        children: windows.map((w) {
          return WindowItem( key: Key(w.id), id: w.id, iconKey: w.iconKey);
        }).toList(),
      ),
    );
  }
}
