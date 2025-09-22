import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:os/features/apps/test/test_screen.dart';
import 'package:os/features/window/models/window_data_model.dart';
import 'package:os/features/window/models/window_item_data_model.dart';
import 'package:os/features/window/presentation/sidebar.dart';
import 'package:os/features/window/presentation/title_bar/title_bar.dart';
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
    return Offset(globalPosition.dx, globalPosition.dy + (size.height / 2) - itemSize.height / 2);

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
        scale: w.isMinimized ? .1 : 1,
        duration: Duration(milliseconds: w.animate ? 200 : 0),
        alignment: Alignment.centerLeft,
        curve: Curves.easeOutCubic,
        child: AnimatedOpacity(
          opacity: w.closing || w.isMinimized ? 0 : 1,
          duration: Duration(milliseconds: w.closing || w.isMinimized ? 200 : 0),
          curve: Curves.easeOutCubic,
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
                  decoration: BoxDecoration(color: const Color.fromARGB(250, 255, 255, 255), borderRadius: w.isMaximized ? BorderRadius.circular(0) : BorderRadius.circular(15)),
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          Sidebar(id: widget.id),
                          Expanded(
                            child: Column(
                              children: [
                                GestureDetector(
                                  onPanUpdate: (details) {
                                    ref.read(windowItemProvider(widget.id).notifier).moveWindow(details.delta.dx, details.delta.dy);
                                  },
                                  child: TitleBar(id: widget.id),
                                ),
                                TestScreen(),
                              ],
                            ),
                          ),
                          // Expanded(child: Center(child: WinVideoPlayer(controller))),
                        ],
                      ),

                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: GestureDetector(
                          onPanUpdate: (details) {
                            ref.read(windowItemProvider(widget.id).notifier).resizeWindow(details.delta.dx, details.delta.dy);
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
                            ref.read(windowItemProvider(widget.id).notifier).resizeWindow(details.delta.dx, null);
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
                            ref.read(windowItemProvider(widget.id).notifier).resizeWindow(null, details.delta.dy);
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
    );
  }
}
