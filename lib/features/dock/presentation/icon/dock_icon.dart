import 'dart:async';
import 'dart:developer';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_portal/flutter_portal.dart';
import 'package:os/features/dock/providers/dock_provider.dart';
import 'package:os/features/window/models/window_data_model.dart';
import 'package:os/features/window/models/window_item_data_model.dart';
import 'package:os/features/window/providers/window_item_provider.dart';
import 'package:os/features/window/providers/window_provider.dart';
import 'package:ulid/ulid.dart';
import 'dart:ui' as ui;

class WidgetImage {
  final String id;
  final Uint8List? pngBytes;
  final GlobalKey globalKey;
  WidgetImage({required this.id, this.pngBytes, required this.globalKey});
}

class DockIcon extends ConsumerStatefulWidget {
  const DockIcon({super.key, required this.icon, required this.name, required this.iconKey});
  final String icon;
  final String name;
  final GlobalKey iconKey;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _DockIconState();
}

class _DockIconState extends ConsumerState<DockIcon> {
  // bool _hovering = false;
  List<WidgetImage>? _pngBytes;
  Timer? _hoverTimer;
  Future<void> _capturePng() async {
    try {
      final window = ref.read(windowProvider).where((w) => w.appName == widget.name);
      if (window.isEmpty) {
        setState(() {
          _pngBytes = null;
        });
        return;
      }
      final globalKey = window.map((w) => WidgetImage(id: w.id, globalKey: ref.read(windowItemProvider(w.id)).globalKey));
      List<WidgetImage> tempWidgetImages = [];
      for (var globalKey in globalKey) {
        RenderRepaintBoundary boundary = globalKey.globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
        ui.Image image = await boundary.toImage(pixelRatio: 3.0);
        ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
        Uint8List pngBytes = byteData!.buffer.asUint8List();
        tempWidgetImages.add(WidgetImage(id: globalKey.id, pngBytes: pngBytes, globalKey: globalKey.globalKey));
      }
      setState(() {
        _pngBytes = tempWidgetImages;
      });
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final windows = ref.watch(windowProvider);
    final hoverName = ref.watch(dockProvider).hoverName;
    return PortalTarget(
      visible: hoverName == widget.name,
      anchor: const Aligned(
        follower: Alignment.centerLeft, // จุดยึดของ tooltip
        target: Alignment.centerRight, // จุดยึดของปุ่ม/ไอคอน
        offset: Offset(8, 0), // ขยับออกมานิดหน่อย
      ),

      closeDuration: Duration(milliseconds: 100),
      portalFollower: MouseRegion(
        onEnter: (event) => ref.read(dockProvider.notifier).setHoverName(widget.name),
        onExit: (event) {
          ref.read(dockProvider.notifier).clearHoverName();
          setState(() {
            _pngBytes = null;
          });
        },
        child: _pngBytes != null
            ? Container(
                padding: const EdgeInsets.all(0),
                decoration: BoxDecoration(color: const Color.fromARGB(109, 255, 255, 255), borderRadius: BorderRadius.circular(15)),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 0,
                  children: [
                    ..._pngBytes!.map(
                      (pngBytes) => ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Material(
                          elevation: 0,
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              ref.read(dockProvider.notifier).clearHoverName();
                              ref.read(windowItemProvider(pngBytes.id).notifier).minimizeWindow();
                            },
                            onHover: (hovering) {
                              // ตรวจสอบว่า hover หรือไม่
                              print("Hover: $hovering");
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Container(padding: const EdgeInsets.all(8), width: 150, child: Image.memory(pngBytes.pngBytes!)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : Material(
                elevation: 0,
                color: const Color.fromARGB(109, 255, 255, 255),
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  child: Text(widget.name, style: TextStyle(color: Colors.grey[900])),
                ),
              ),
      ),
      child: GestureDetector(
        onTap: () {
          _hoverTimer?.cancel();
          final window = ref.read(windowProvider).where((w) => w.appName == widget.name);
          if (window.isEmpty) {
            ref.read(windowProvider.notifier).addWindow(widget.name, widget.iconKey);
          } else {
            ref.read(windowProvider.notifier).bringToFront(window.first.id);
            ref.read(windowItemProvider(window.first.id).notifier).minimizeWindow();
            ref.read(dockProvider.notifier).clearHoverName();
            setState(() {
              _pngBytes = null;
            });
          }
        },
        child: MouseRegion(
          onEnter: (event) {
            _capturePng();
            // _hoverTimer?.cancel();
            _hoverTimer = Timer(const Duration(milliseconds: 400), () {
              ref.read(dockProvider.notifier).setHoverName(widget.name);
            });
          },
          onExit: (event) {
            _hoverTimer?.cancel();
            ref.read(dockProvider.notifier).clearHoverName();
            // setState(() => _hovering = false);
            // setState(() => _pngBytes = null);
          },
          child: Stack(
            key: widget.iconKey,
            children: [
              if (windows.any((w) => w.appName == widget.name))
                Positioned(
                  bottom: 0,
                  top: 0,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 4,
                        height: 8,
                        decoration: BoxDecoration(color: const Color.fromARGB(174, 255, 255, 255), borderRadius: BorderRadius.circular(30)),
                      ),
                    ],
                  ),
                ),
              Image.asset(widget.icon),
            ],
          ),
        ),
      ),
    );
  }
}
