import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:os/features/dock/presentation/icon/dock_icon.dart';

class DockWidget extends ConsumerStatefulWidget {
  const DockWidget({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _DockWidgetState();
}

class _DockWidgetState extends ConsumerState<DockWidget> {
  final GlobalKey _iconKey = GlobalKey();
  

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: 65,
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: const Color.fromARGB(85, 255, 255, 255),
              border: Border.all(color: const Color.fromARGB(66, 195, 195, 195)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DockIcon(icon: 'assets/images/icons/wins.png', name: 'Windows', iconKey: GlobalKey()),
                DockIcon(icon: 'assets/images/icons/bitwarden.png', name: 'Bitwarden', iconKey: GlobalKey()),
                DockIcon(icon: 'assets/images/icons/processing.png', name: 'Processing', iconKey: GlobalKey()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
