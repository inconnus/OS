import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:os/features/window/models/window_data_model.dart';
import 'package:os/features/window/models/window_item_data_model.dart';
import 'package:os/features/window/providers/window_item_provider.dart';

class WindowItem extends ConsumerStatefulWidget {
  const WindowItem({super.key, required this.id, required this.iconKey});
  final GlobalKey iconKey;
  final String id;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _WindowItemState();
}

class _WindowItemState extends ConsumerState<WindowItem> {
  Offset _findPosition(WindowItemData w) {
    final RenderBox renderBox = widget.iconKey.currentContext!.findRenderObject() as RenderBox;
    final RenderBox itemBox = w.globalKey.currentContext!.findRenderObject() as RenderBox;
    final Size size = renderBox.size;
    final Size itemSize = itemBox.size;

    // ตำแหน่งบนจอ (Global position)
    final Offset globalPosition = renderBox.localToGlobal(Offset.zero);
    return Offset(globalPosition.dx , globalPosition.dy + (size.height/2) - itemSize.height / 2);

    // // ตำแหน่งภายใน parent (Local position)
    // final Offset localPosition = renderBox.localToGlobal(Offset.zero, ancestor: context.findRenderObject());

    // // ขนาดของ widget
    // final Size size = renderBox.size;

    // print("Global: $globalPosition, Size: $size");
  }

  @override
  Widget build(BuildContext context) {
    final w = ref.watch(windowItemProvider(widget.id));
    return AnimatedPositioned(
      duration: Duration(milliseconds: w.animate ? 200 : 0),
      curve: Curves.easeOutCubic,
      key: Key(w.id.toString()),
      left: w.isMaximized
          ? 0
          : w.isMinimized
          ? _findPosition(w).dx
          : w.x,
      top: w.isMaximized
          ? 0
          : w.isMinimized
          ? _findPosition(w).dy
          : w.y,
      child: AnimatedScale(
        scale: w.isMinimized ? .2 : 1,
        duration: Duration(milliseconds: w.animate ? 200 : 0),
        alignment: Alignment.centerLeft,
        curve: Curves.easeOutCubic,
        child: AnimatedOpacity(
          opacity: w.closing || w.isMinimized ? 0 : 1,
          duration: Duration(milliseconds: w.closing || w.isMinimized ? 200 : 0),
          curve: Curves.easeOutCubic,
          child: GestureDetector(
            // onPanStart: (details) => ref.read(windowProvider.notifier).bringToFront(w),
            onPanUpdate: (details) {
              ref.read(windowItemProvider(widget.id).notifier).moveWindow(details.delta.dx, details.delta.dy);
            },
            child: RepaintBoundary(
              key: w.globalKey,
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [BoxShadow(color: const Color.fromARGB(46, 0, 0, 0), blurRadius: 6, offset: Offset(2, 2))],
                  borderRadius: BorderRadius.circular(25),
                ),
                child: ClipRRect(
                  borderRadius: w.isMaximized ? BorderRadius.circular(0) : BorderRadius.circular(25),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: w.animate ? 200 : 0),
                    curve: Curves.easeOutCubic,
                    width: w.isMaximized ? MediaQuery.of(context).size.width : w.w,
                    height: w.isMaximized ? MediaQuery.of(context).size.height : w.h,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: w.isMaximized ? BorderRadius.circular(0) : BorderRadius.circular(15),
                    ),
                    child: Stack(
                      children: [
                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Color(0xFFFAFAFA),
                                boxShadow: [BoxShadow(color: const Color.fromARGB(15, 0, 0, 0), blurRadius: 6, offset: Offset(2, 2))],
                                borderRadius: BorderRadius.circular(15),
                              ),
                              width: 230,
                            ),
                            Expanded(child: Center(child: Text("Window ${w.id}"))),
                          ],
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Row(
                            spacing: 8,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  ref.read(windowItemProvider(widget.id).notifier).minimizeWindow();
                                },
                                child: Container(
                                  width: 15,
                                  height: 15,
                                  decoration: BoxDecoration(color: Color(0xFFfac800), borderRadius: BorderRadius.circular(10)),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  ref.read(windowItemProvider(widget.id).notifier).maximizeWindow();
                                },
                                child: Container(
                                  width: 15,
                                  height: 15,
                                  decoration: BoxDecoration(color: Color(0xFF33c759), borderRadius: BorderRadius.circular(10)),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  ref.read(windowItemProvider(widget.id).notifier).closeWindow();
                                },
                                child: Container(
                                  width: 15,
                                  height: 15,
                                  decoration: BoxDecoration(color: Color(0xFFff5b5e), borderRadius: BorderRadius.circular(10)),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: GestureDetector(
                            onPanUpdate: (details) {
                              // setState(() {
                              //   w.w += details.delta.dx;
                              //   w.h += details.delta.dy;
                              //   if (w.w < 100) w.w = 100;
                              //   if (w.h < 80) w.h = 80;
                              // });
                            },
                            child: MouseRegion(
                              cursor: SystemMouseCursors.resizeUpLeftDownRight,
                              child: Container(
                                width: 16,
                                height: 16,
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.only(topLeft: Radius.circular(4)),
                                ),
                              ),
                            ),
                          ),
                        ),
                        // ✅ Handle resize - right edge
                        Positioned(
                          right: 0,
                          top: 0,
                          bottom: 0,
                          child: GestureDetector(
                            onPanUpdate: (details) {
                              print(details.delta.dx);
                              // ref.read(windowItemProvider(widget.data).notifier).moveWindow(w.x + details.delta.dx, w.y + details.delta.dy);
                              // setState(() {
                              //   w.w += details.delta.dx;
                              //   if (w.w < 100) w.w = 100;
                              // });
                            },
                            child: MouseRegion(
                              cursor: SystemMouseCursors.resizeLeftRight,
                              child: Container(width: 6, color: Colors.transparent),
                            ),
                          ),
                        ),
                        // ✅ Handle resize - bottom edge
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: GestureDetector(
                            onPanUpdate: (details) {
                              // setState(() {
                              //   w.h += details.delta.dy;
                              //   if (w.h < 80) w.h = 80;
                              // });
                            },
                            child: MouseRegion(
                              cursor: SystemMouseCursors.resizeUpDown,
                              child: Container(height: 6, color: Colors.transparent),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
