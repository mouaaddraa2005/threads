import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../shared/heart.dart';

class CreatePage extends StatelessWidget {
  const CreatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 🔹 Big image in center with Hero animation
          Center(
              child: Image.asset(
                'assets/like.png',
                fit: BoxFit.contain, // image stays centered
                width: double.infinity,
                height: double.infinity,
              ),
          ),

          // 🔹 Top bar (close + more)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Close button
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white, size: 28),
                    onPressed: () => Navigator.pop(context),
                  ),
                  // More button
                  IconButton(
                    icon: const Icon(Icons.more_vert,
                        color: Colors.white, size: 28),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),

          // 🔹 Bottom reaction row
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  children: [
                    Heart(),
                    const SizedBox(width: 6),
                    Text('500',
                        style:
                        const TextStyle(color: Colors.white, fontSize: 14)),
                  ],
                ),
                Row(
                  children: [
                    const FaIcon(FontAwesomeIcons.comment,
                        color: Colors.white, size: 22),
                    const SizedBox(width: 6),
                    Text('20',
                        style:
                        const TextStyle(color: Colors.white, fontSize: 14)),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.autorenew,
                        color: Colors.white, size: 22),
                    const SizedBox(width: 6),
                    Text('100',
                        style:
                        const TextStyle(color: Colors.white, fontSize: 14)),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.send, color: Colors.white, size: 22),
                    const SizedBox(width: 6),
                    Text('200',
                        style:
                        const TextStyle(color: Colors.white, fontSize: 14)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
