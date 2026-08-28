import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.menu, size: 30, color: Colors.white),
        onPressed: () {},
      ),
      title: const Text(
        'JobZero',
        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: -0.5),
      ),
      actions: [
        IconButton(icon: const Icon(Icons.add_box_outlined, size: 26), onPressed: () {}),
        IconButton(icon: const Icon(Icons.search, size: 26), onPressed: () {}),
        Stack(
          alignment: Alignment.center,
          children: [
            IconButton(icon: const Icon(Icons.chat_bubble_outline, size: 24), onPressed: () {}),
            Positioned(
              right: 6,
              top: 8,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                child: const Text('8', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            )
          ],
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}