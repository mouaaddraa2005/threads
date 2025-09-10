import 'package:flutter/material.dart';
import 'package:untitled13/pages/searchmain.dart';
import '../shared/publist.dart';
import 'search_page.dart';
import 'create_page.dart';
import 'activity_page.dart';
import 'profile_page.dart';

class HomeFeed extends StatefulWidget {
  const HomeFeed({super.key});

  @override
  State<HomeFeed> createState() => _HomeFeedState();
}

class _HomeFeedState extends State<HomeFeed> {
  int _currentIndex = 0;

  Route _slideFadeTransition(Widget page, {bool fromRight = true}) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Direction: from right or left
        final begin = Offset(fromRight ? 1.0 : -1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        final fadeTween = Tween<double>(begin: 0.0, end: 1.0);

        return SlideTransition(
          position: animation.drive(tween),
          child: FadeTransition(
            opacity: animation.drive(fadeTween),
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
  }

  // Build the pages in a method instead of initializer
  List<Widget> _buildPages() {
    return [
      // Home Feed
      SafeArea(
        child: Column(
          children: [
            // 🔹 Custom header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Builder(
                    builder: (context) {
                      return IconButton(
                        icon: const Icon(Icons.drag_handle,
                            color: Colors.grey, size: 28),
                        onPressed: () {
                          Scaffold.of(context).openDrawer();
                        },
                      );
                    },
                  ),
                  SizedBox(
                    height: 45,
                    child: Image.asset('assets/threads_logo.png'),
                  ),
                  IconButton(
                    icon: const Icon(Icons.search,
                        color: Colors.grey, size: 28),
                    onPressed: () {
                      Navigator.push(
                        context,
                        _slideFadeTransition(const Searchmain(), fromRight: true),
                      );
                    },
                  ),
                ],
              ),
            ),

            // 🔹 Post input area
            Row(
              children: [
                const SizedBox(width: 10),
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.grey,
                  backgroundImage: const AssetImage('assets/profile.jpg'),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('mouad_dev',
                        style: TextStyle(color: Colors.white, fontSize: 16)),
                    Text("What's new?",
                        style: TextStyle(color: Colors.grey, fontSize: 14)),
                  ],
                )
              ],
            ),

            const SizedBox(height: 10),
            const Divider(height: 1, color: Colors.grey, thickness: 0.5),
            const SizedBox(height: 10),

            // ✅ Expanded now works inside this Column
            const Expanded(child: Publist()),
          ],
        ),
      ),

      // Other tabs
      const SearchPage(),
      const CreatePage(),
      const ActivityPage(),
      const ProfilePage(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      drawer: Drawer(
        backgroundColor: Colors.black,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Text('Feeds',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    Spacer(),
                    Icon(Icons.add_circle_outline_sharp,
                        color: Colors.grey, size: 28),
                    SizedBox(width: 20),
                    Icon(Icons.mode_edit_outlined,
                        color: Colors.grey, size: 28),
                  ],
                ),
                const SizedBox(height: 20),
          
                /// 🔹 Buttons row (Favorite + Save)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.grey),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: Colors.black,
                        ),
                        onPressed: () {},
                        icon: const Icon(Icons.favorite_border,
                            color: Colors.white, size: 22),
                        label: const SizedBox.shrink(), // no text
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.grey),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: Colors.black,
                        ),
                        onPressed: () {},
                        icon: const Icon(Icons.bookmark_border,
                            color: Colors.white, size: 22),
                        label: const SizedBox.shrink(), // no text
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
          
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Padding(
                          padding: EdgeInsets.all(12),
                          child: Text('\tFor you',
                              style:
                              TextStyle(color: Colors.white, fontSize: 16)),
                        ),
                        Divider(height: 1, color: Colors.grey, thickness: 0.5),
                        Padding(
                          padding: EdgeInsets.all(12),
                          child: Text('\tFollowing',
                              style:
                              TextStyle(color: Colors.white, fontSize: 16)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      // 🔹 Switch between tabs
      body: _buildPages()[_currentIndex],

      // 🔹 Threads-style bottom navbar
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mail_outline_outlined),
            activeIcon: Icon(Icons.mail),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline, size: 32),
            activeIcon: Icon(Icons.add_circle, size: 32),
            label: "Create",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: "Activity",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}