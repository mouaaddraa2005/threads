import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../models/pub.dart';
import '../shared/heart.dart';

class Detail extends StatelessWidget {
  final Pub pub;

  const Detail({super.key, required this.pub});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 🔹 Big image in center with Hero animation
          Center(
            child: Hero(
              tag: pub.imageUrl,
              child: Image.asset(
                pub.imageUrl,
                fit: BoxFit.contain, // image stays centered
                width: double.infinity,
                height: double.infinity,
              ),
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
                    Text('${pub.likes}',
                        style:
                        const TextStyle(color: Colors.white, fontSize: 14)),
                  ],
                ),
                Row(
                  children: [
                    const FaIcon(FontAwesomeIcons.comment,
                        color: Colors.white, size: 22),
                    const SizedBox(width: 6),
                    Text('${pub.comments}',
                        style:
                        const TextStyle(color: Colors.white, fontSize: 14)),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.autorenew,
                        color: Colors.white, size: 22),
                    const SizedBox(width: 6),
                    Text('${pub.reposts}',
                        style:
                        const TextStyle(color: Colors.white, fontSize: 14)),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.send, color: Colors.white, size: 22),
                    const SizedBox(width: 6),
                    Text('${pub.shares}',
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
