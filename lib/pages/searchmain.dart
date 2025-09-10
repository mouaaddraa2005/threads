import 'package:flutter/material.dart';

import '../shared/followers.dart';

class Searchmain extends StatelessWidget {
  const Searchmain({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Search', style: TextStyle(color: Colors.white, fontSize: 30,fontWeight: FontWeight.bold)),
      ),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 🔹 Drag handle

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
    );
  }
}
