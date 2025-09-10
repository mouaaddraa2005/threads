import 'package:flutter/material.dart';

// 🔹 Model class (you can keep it if needed later)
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
void Share(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: const Color(0xFF1C1C1E),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.7, // 👈 60% height
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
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
          
                  // 🔹 Title image
                  Image.asset('assets/share.png', width: 300),
          
                  const SizedBox(height: 16),
          
                  // 🔹 Action buttons row
                  // 🔹 Action buttons row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Download button
                      Material(
                        color: Colors.transparent, // keep ripple visible on dark bg
                        child: InkWell(
                          onTap: () {
                            // handle download
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            width: 140,
                            height: 90,
                            decoration: BoxDecoration(
                              color: Colors.grey[900],
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(Icons.save_alt_outlined, color: Colors.white, size: 28),
                                SizedBox(height: 8),
                                Text(
                                  "Download",
                                  style: TextStyle(color: Colors.white, fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Scan button
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            // handle scan
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            width: 140,
                            height: 90,
                            decoration: BoxDecoration(
                              color: Colors.grey[900],
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(Icons.qr_code_scanner_outlined,
                                    color: Colors.white, size: 28),
                                SizedBox(height: 8),
                                Text(
                                  "Scan",
                                  style: TextStyle(color: Colors.white, fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),
          
                  // 🔹 Copy & Share section
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: const [
                            Text(
                              'Copy link',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16),
                            ),
                            Spacer(),
                            Icon(Icons.link, color: Colors.white, size: 22),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Divider(height: 1, color: Colors.grey[700], thickness: 0.7),
                        const SizedBox(height: 12),
                        Row(
                          children: const [
                            Text(
                              'Share to',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16),
                            ),
                            Spacer(),
                            Icon(Icons.file_upload_outlined,
                                color: Colors.white, size: 22),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
