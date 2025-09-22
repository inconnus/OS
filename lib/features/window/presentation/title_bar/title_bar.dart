import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:os/features/window/providers/window_item_provider.dart';

class TitleBar extends ConsumerStatefulWidget {
  const TitleBar({super.key, required this.id});
  final String id;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TitleBarState();
}

class _TitleBarState extends ConsumerState<TitleBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      // padding: const EdgeInsets.all(14),
      padding: const EdgeInsets.only(left: 14, right: 14, ),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 8,
        children: [
          Container(
            padding: EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Row(
              children: [
                IconButton(
                  iconSize: 25,
                    color: Colors.grey[700]!,
                  constraints: BoxConstraints(maxHeight: 25),
                  padding: EdgeInsets.zero,
                  onPressed: () {},
                  icon: Icon(Icons.chevron_left_rounded),
                ),
                SizedBox(width: 5),
                IconButton(
                  iconSize: 25,
                  color: Colors.grey[300]!,
                  constraints: BoxConstraints(maxHeight: 25),
                  padding: EdgeInsets.zero,
                  onPressed: () {},
                  icon: Icon(Icons.chevron_right_rounded),
                ),
              ],
            ),
          ),
          Text('Windows', style: TextStyle( fontWeight: FontWeight.w500),),
          Row(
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
        ],
      ),
    );
  }
}
