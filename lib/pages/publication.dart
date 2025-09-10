import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../shared/bottom_sheet.dart';

class Publication extends StatefulWidget {
  const Publication({super.key});

  @override
  State<Publication> createState() => _PublicationState();
}

class _PublicationState extends State<Publication> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Left column → avatar + vertical line
          Column(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage: const AssetImage('assets/profile.jpg'),
                backgroundColor: Colors.grey[800],
              ),
              const SizedBox(height: 6),
              Container(
                width: 2,
                height: 60,
                color: Colors.black,
              ),
            ],
          ),

          const SizedBox(width: 10),

          /// Right column → content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Name + time + more icon
                Row(
                  children: [
                    const Text(
                      'mouad_dev',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '2h',
                      style: TextStyle(color: Colors.grey[400], fontSize: 14),
                    ),
                    const Spacer(),
                    /// 🔹 FIX: Use IconButton instead of Icon
                    IconButton(
                      icon: const Icon(Icons.more_horiz, color: Colors.grey, size: 22),
                      onPressed: () => showMoreOptions(context),
                    ),

                  ],
                ),

                /// Post text
                const Text(
                  "Riverpod is a state management library for Flutter and Dart. "
                      "It helps you manage and share application state (like user data, app settings, authentication status, etc.) "
                      "across your app in a clean, testable, and scalable way.",
                  style: TextStyle(color: Colors.grey, fontSize: 14, height: 1.4),
                ),

                const SizedBox(height: 10),

                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'assets/images.jpg',
                    fit: BoxFit.cover,
                    height: 200,
                    width: double.infinity,
                  ),
                ),

                /// Reaction icons
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.favorite_border,
                          color: Colors.grey, size: 22),
                    ),
                    Text('3k',
                        style: TextStyle(color: Colors.grey[400], fontSize: 14)),
                    IconButton(
                      onPressed: () {},
                      icon: const FaIcon(FontAwesomeIcons.comment,
                          color: Colors.grey, size: 20),
                    ),
                    Text('500',
                        style: TextStyle(color: Colors.grey[400], fontSize: 14)),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.autorenew,
                          color: Colors.grey, size: 22),
                    ),
                    Text('200',
                        style: TextStyle(color: Colors.grey[400], fontSize: 14)),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.send,
                          color: Colors.grey, size: 22),
                    ),
                    Text('100',
                        style: TextStyle(color: Colors.grey[400], fontSize: 14)),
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
