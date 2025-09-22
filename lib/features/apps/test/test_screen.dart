import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TestScreen extends ConsumerStatefulWidget {
  const TestScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TestScreenState();
}

class _TestScreenState extends ConsumerState<TestScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      // child: ListView.separated(
      //   itemBuilder: (context, index) {
      //     return Container(height: 100, width: 100, color: Colors.red);
      //   },
      //   separatorBuilder: (context, index) {
      //     return SizedBox(height: 10);
      //   },
      //   itemCount: 10,
      // ),
    );
  }
}
