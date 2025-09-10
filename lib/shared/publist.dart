import 'package:flutter/material.dart';
import 'package:untitled13/shared/sharemain.dart';
import '../models/pub.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../pages/detail.dart';
import 'bottom_sheet.dart';
import 'heart.dart';

class Publist extends StatefulWidget {
  const Publist({super.key});

  @override
  State<Publist> createState() => _PublistState();
}

class _PublistState extends State<Publist> {
  List<Widget> pubs = [];

  @override
  void initState() {
    super.initState();
    _addPubs();
  }

  void _addPubs() {
    final List<Pub> _pubsList = [
      Pub(
        username: 'mouad_dev',
        imageUrl: 'assets/images.jpg',
        profileImageUrl: 'assets/profile.jpg',
        content: "Like the post",
        time: '2h',
        likes: 3000,
        comments: 500,
        reposts: 200,
        shares: 100,
      ),
      Pub(
        username: 'mouad_dev',
        imageUrl: 'assets/images2.jpg',
        profileImageUrl: 'assets/profile.jpg',
        content: "Share the post",
        time: '5h',
        likes: 400,
        comments: 100,
        reposts: 50,
        shares: 300,
      ),
      Pub(
        username: 'mouad_dev',
        imageUrl: 'assets/images3.jpg',
        profileImageUrl: 'assets/profile.jpg',
        content: "Share the post",
        time: '5h',
        likes: 700,
        comments: 50,
        reposts: 90,
        shares: 300,
      ),
      Pub(
        username: 'mouad_dev',
        imageUrl: 'assets/images4.jpg',
        profileImageUrl: 'assets/profile.jpg',
        content: "Share the post",
        time: '2 days',
        likes: 400,
        comments: 100,
        reposts: 50,
        shares: 300,
      ),
      Pub(
        username: 'mouad_dev',
        imageUrl: 'assets/images5.jpg',
        profileImageUrl: 'assets/profile.jpg',
        content: "Share the post",
        time: '5h',
        likes: 400,
        comments: 100,
        reposts: 50,
        shares: 300,
      ),
      Pub(
        username: 'mouad_dev',
        imageUrl: 'assets/images6.jpg',
        profileImageUrl: 'assets/profile.jpg',
        content: "Share the post",
        time: '5h',
        likes: 400,
        comments: 100,
        reposts: 50,
        shares: 300,
      ),
      Pub(
        username: 'mouad_dev',
        imageUrl: 'assets/images7.jpg',
        profileImageUrl: 'assets/profile.jpg',
        content: "Share the post",
        time: '5h',
        likes: 400,
        comments: 100,
        reposts: 50,
        shares: 300,
      ),
    ];

    pubs = _pubsList.map((pub) => _buildTile(pub)).toList();
  }

  Widget _buildTile(Pub pub) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Left column → avatar + line
          Column(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage: AssetImage(pub.profileImageUrl),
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
                /// Name + time + more
                Row(
                  children: [
                    Text(
                      pub.username,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      pub.time,
                      style: TextStyle(color: Colors.grey[400], fontSize: 14),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.more_horiz, color: Colors.grey, size: 22),
                      onPressed: () => showMoreOptions(context),
                    ),

                  ],
                ),

                /// Post text
                Text(
                  pub.content,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 10),

                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => Detail(pub: pub), // 👈 pass pub here
                        ),
                      );
                    },
                    child: Hero(
                      tag: pub.imageUrl, // same tag as in Detail
                      child: Image.asset(
                        pub.imageUrl,
                        fit: BoxFit.cover,
                        height: 200,
                        width: double.infinity,
                      ),
                    ),
                  ),
                ),


                /// Reaction icons
                Row(
                  children: [
                    Heart(),
                    Text('${pub.likes}',
                        style:
                        TextStyle(color: Colors.grey[400], fontSize: 14)),
                    IconButton(
                      onPressed: () {},
                      icon: const FaIcon(FontAwesomeIcons.comment,
                          color: Colors.grey, size: 22),
                    ),
                    Text('${pub.comments}',
                        style:
                        TextStyle(color: Colors.grey[400], fontSize: 14)),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.autorenew,
                          color: Colors.grey, size: 22),
                    ),
                    Text('${pub.reposts}',
                        style:
                        TextStyle(color: Colors.grey[400], fontSize: 14)),
                    IconButton(
                      onPressed: () => Sharemain(context),
                      icon: const Icon(Icons.send,
                          color: Colors.grey, size: 22),
                    ),
                    Text('${pub.shares}',
                        style:
                        TextStyle(color: Colors.grey[400], fontSize: 14)),
                  ],
                ),
                SizedBox(height: 10),
                Divider(height: 1, color: Colors.grey, thickness: 0.5),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: pubs,
    );
  }
}
