import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:os/features/window/providers/window_item_provider.dart';

class Sidebar extends ConsumerStatefulWidget {
  const Sidebar({super.key, required this.id});
  final String id;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SidebarState();
}

class _SidebarState extends ConsumerState<Sidebar> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, top: 8, bottom: 8),
      child: Container(
        decoration: BoxDecoration(
          color: Color.fromARGB(245, 250, 250, 250),
          boxShadow: [BoxShadow(color: const Color.fromARGB(15, 0, 0, 0), blurRadius: 10, offset: Offset(6, 2))],
          borderRadius: BorderRadius.circular(15),
        ),
        padding: EdgeInsets.only(left: 10, right: 10, top: 2, bottom: 10),
        width: 230,
        height: double.infinity,
        child: Column(
          children: [
            GestureDetector(
              onPanUpdate: (details) {
                ref.read(windowItemProvider(widget.id).notifier).moveWindow(details.delta.dx, details.delta.dy);
              },
              child: Container(
                color: Colors.transparent,
                child: Row(
                  children: [
                    Image.asset('assets/images/icons/bitwarden.png', width: 30, height: 30),
                    SizedBox(width: 10),
                    Text('Bitwarden', style: TextStyle(fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Theme(
                      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        initiallyExpanded: true,
                        childrenPadding: EdgeInsets.zero,
                        tilePadding: EdgeInsets.zero,
                        iconColor: Colors.grey[700]!,
                        expansionAnimationStyle: AnimationStyle(duration: Duration(milliseconds: 100), curve: Curves.easeOut),
                        title: Text(
                          'Locations',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey[700]!),
                        ),
                        minTileHeight: 20,
                        children: [
                          _sidebarItem(Icons.desktop_windows_outlined, 'Desktop'),
                          _sidebarItem(Icons.home_outlined, 'Applications'),
                          _sidebarItem(Icons.document_scanner_outlined, 'Documents'),
                          _sidebarItem(Icons.download_outlined, 'Downloads'),
                          _sidebarItem(Icons.music_note_outlined, 'Music'),
                          _sidebarItem(Icons.image_outlined, 'Pictures'),
                        ],
                      ),
                    ),
                    Theme(
                      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        initiallyExpanded: true,
                        childrenPadding: EdgeInsets.zero,
                        tilePadding: EdgeInsets.zero,
                        iconColor: Colors.grey[700]!,
                        expansionAnimationStyle: AnimationStyle(duration: Duration(milliseconds: 100), curve: Curves.easeOut),
                        title: Text(
                          'Locations',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey[700]!),
                        ),
                        minTileHeight: 20,
                        children: [
                          _sidebarItem(Icons.desktop_windows_outlined, 'Desktop'),
                          _sidebarItem(Icons.home_outlined, 'Applications'),
                          _sidebarItem(Icons.document_scanner_outlined, 'Documents'),
                          _sidebarItem(Icons.download_outlined, 'Downloads'),
                          _sidebarItem(Icons.music_note_outlined, 'Music'),
                          _sidebarItem(Icons.image_outlined, 'Pictures'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _sidebarItem(IconData icon, String text) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(10),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          print(text);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
          child: Row(
            spacing: 5,
            children: [
              SizedBox(
                width: 20,
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, size: 18)]),
              ),
              Text(text, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ),
    ),
  );
}
