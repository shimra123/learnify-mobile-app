import 'package:learnify_project03/src/quick_access/presentation/widgets/tab_tile.dart';
import 'package:flutter/material.dart';

class QuickAccessTabBar extends StatelessWidget {
  const QuickAccessTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        TabTile(index: 0, title: 'Document'),
        TabTile(index: 1, title: 'Exams'),
        TabTile(index: 2, title: 'Exam Details'),
      ],
    );
  }
}
