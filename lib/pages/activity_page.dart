import 'package:flutter/material.dart';

class ActivityPage extends StatelessWidget {
  const ActivityPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Strongly typed activity list
    final List<Map<String, dynamic>> activities = [
      {
        "username": "gyr_54",
        "time": "2d",
        "action": "Followed you",
        "followBack": true,
        "img": "assets/profiles/profile1.jpg",
      },
      {
        "username": "coder_js",
        "time": "3d",
        "action": "Follow suggestion",
        "followBack": false,
        "img": "assets/profiles/profile2.jpg",
      },
      {
        "username": "cs_coder",
        "time": "5d",
        "action": "Follow suggestion",
        "followBack": false,
        "img": "assets/profiles/profile3.jpg",
      },
      {
        "username": "code.more",
        "time": "6d",
        "action": "Follow suggestion",
        "followBack": false,
        "img": "assets/profiles/profile4.jpg",
      },
      {
        "username": "unknown_000",
        "time": "31/8/25",
        "action": "Follow suggestion",
        "followBack": false,
        "img": "assets/profiles/profile5.jpg",
      },
      {
        "username": "kim",
        "time": "30/8/25",
        "action": "Follow suggestion",
        "followBack": false,
        "img": "assets/profiles/profile6.jpg",
      },
      {
        "username": "ali",
        "time": "29/8/25",
        "action": "Followed you",
        "followBack": true,
        "img": "assets/profiles/profile7.jpg",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Activity",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 Tabs row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: SingleChildScrollView(
              child: Row(
                children: [
                  _buildTab("All", true),
                  _buildTab("Follows", false),
                  _buildTab("Conversations", false),
                  _buildTab("Reposts", false),
                ],
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              "Previous",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          // 🔹 Activity list
          Expanded(
            child: ListView.builder(
              itemCount: activities.length,
              itemBuilder: (context, index) {
                final item = activities[index];
                return ListTile(
                  leading: CircleAvatar(
                      backgroundImage: AssetImage(item["img"] as String),
                      backgroundColor: Colors.grey[800],
                ),

                title: Row(
                    children: [
                      Text(
                        item["username"] as String,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        item["time"] as String,
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  subtitle: Text(
                    item["action"] as String,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 13,
                    ),
                  ),
                  trailing: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      (item["followBack"] as bool) ? "Follow back" : "Follow",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Helper widget for tabs
  Widget _buildTab(String text, bool selected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: selected ? Colors.white : Colors.grey[900],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? Colors.black : Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
