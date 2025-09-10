import 'package:flutter/material.dart';

// 🔹 Model class
class Follower {
  final String username;
  final String name;
  final String image;
  bool isFollowing;

  Follower({
    required this.username,
    required this.name,
    required this.image,
    this.isFollowing = false,
  });
}

// 🔹 Bottom sheet opener
void follow(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: const Color(0xFF1C1C1E),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return SafeArea(
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.9,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 🔹 Drag handle
              Container(
                margin: const EdgeInsets.only(top: 10, bottom: 10),
                height: 4,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[700],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              // 🔹 Title
              const Text(
                "Followers",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 12),
              Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 8, right: 4),
                      child: Icon(Icons.search,
                          color: Colors.white54, size: 20),
                    ),
                    Expanded(
                      child: TextField(
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'Search',
                          hintStyle: TextStyle(color: Colors.white54),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 🔹 Followers List
              const Expanded(child: FollowersList()),
            ],
          ),
        ),
      );
    },
  );
}

// 🔹 Followers List Widget with Animated Follow Button
class FollowersList extends StatefulWidget {
  const FollowersList({super.key});

  @override
  _FollowersListState createState() => _FollowersListState();
}

class _FollowersListState extends State<FollowersList> {
  final List<Follower> followers = [
    Follower(
      username: "mouad_dev",
      name: "Mouaad Draa",
      image: "assets/profile.jpg",
      isFollowing: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: followers.length,
      itemBuilder: (context, index) {
        final user = followers[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: AssetImage(user.image),
            radius: 24,
          ),
          title: Text(
            user.username,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            user.name,
            style: const TextStyle(color: Colors.grey, fontSize: 14),
          ),
          trailing: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: user.isFollowing ? Colors.black : Colors.white,
              side: BorderSide(color: Colors.grey.shade700),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              setState(() {
                user.isFollowing = !user.isFollowing; // 🔄 toggle state
              });
            },
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: child,
              ),
              child: Text(
                user.isFollowing ? "Following" : "Follow back",
                key: ValueKey<bool>(user.isFollowing),
                style: TextStyle(
                  color: user.isFollowing ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
