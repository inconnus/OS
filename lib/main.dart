import 'package:flutter/material.dart';
import 'package:flutter_portal/flutter_portal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:os/features/dock/presentation/dock_widget.dart';
import 'package:os/features/window/presentation/window_manger.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ProviderScope(child: const MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Portal(
      child: MaterialApp(
        home: Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.network(
                  'https://images.iphonemod.net/wp-content/uploads/2025/06/macos-tahoe-26-wallpaper-mac-img-1.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              Stack(alignment: Alignment.centerLeft, children: [WindowManger(), DockWidget()]),
            ],
          ),
        ),
      ),
    );
  }
}
