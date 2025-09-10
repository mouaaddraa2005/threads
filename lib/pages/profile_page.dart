import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:untitled13/pages/insights.dart';
import 'package:untitled13/pages/settings.dart';

import '../shared/followers.dart';
import '../shared/share_sheet.dart';
import '../shared/publist.dart'; // 👈 import your Publist

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // 🔹 Custom slide + fade transition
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


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
            onPressed: () {
              Navigator.push(
                context,
                _slideFadeTransition(const Insights(), fromRight: false),
              );
            },
            icon: const FaIcon(FontAwesomeIcons.chartBar,
                size: 20, color: Colors.white)),
        actions: [
          IconButton(
              onPressed: () {},
              icon: const FaIcon(FontAwesomeIcons.magnifyingGlass,
                  size: 20, color: Colors.white)),
          IconButton(
              onPressed: () {},
              icon: const FaIcon(FontAwesomeIcons.instagram,
                  size: 20, color: Colors.white)),
          IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  _slideFadeTransition(const Settings(), fromRight: true),
                );
              },
              icon: const FaIcon(FontAwesomeIcons.bars,
                  size: 20, color: Colors.white)),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // 🔹 Profile header scrolls away
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Mouaad Draa',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22)),
                          Text('mouad_dev',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 18)),
                        ],
                      ),
                      const Spacer(),
                      const CircleAvatar(
                        radius: 26,
                        backgroundColor: Colors.grey,
                        child: CircleAvatar(
                          radius: 25,
                          backgroundColor: Colors.grey,
                          backgroundImage: AssetImage('assets/profile.jpg'),
                        ),
                      ),
                    ],
                  ),
                  Row(children: [
                    const SizedBox(width: 5),
                    TextButton(
                      onPressed: () => follow(context),
                      child: const Text(
                        '1 follower',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ]),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.grey),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            backgroundColor: Colors.black,
                          ),
                          onPressed: () {},
                          child: const Text(
                            'Edit Profile',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.grey),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            backgroundColor: Colors.black,
                          ),
                          onPressed: () {
                            Share(context);
                          },
                          child: const Text(
                            'Share Profile',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 🔹 Publist becomes scrollable feed
          SliverFillRemaining(
            child: Publist(), // 👈 your existing ListView
          ),
        ],
      ),
    );
  }
}
