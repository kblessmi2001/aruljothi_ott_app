import 'package:aruljothi_ott_app/login_page.dart';
import 'package:aruljothi_ott_app/register_page.dart';
import 'package:flutter/material.dart';

import 'content_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<String> sanmarkaImagePaths = const [
    'assets/jothi.png',
    'assets/jothi.png',
    'assets/jothi.png',
    'assets/jothi.png',
    'assets/jothi.png',
  ];

  final List<String> maruthuvamImagePaths = const [
    'assets/jothi.png',
    'assets/jothi.png',
    'assets/jothi.png',
    'assets/jothi.png',
  ];

  final List<String> songsImagePaths = const [
    'assets/jothi.png',
    'assets/jothi.png',
    'assets/jothi.png',
    'assets/jothi.png',
  ];

  // Simulate authentication status
  final bool isLoggedIn = false; // 🔹 Change this to true to test logged-in flow

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.black,
            selectedItemColor: Colors.orange,
            unselectedItemColor: Colors.white,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.tv), label: 'TV'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.download), label: 'Download'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.person), label: 'Profile'),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(left: 16, right: 16),
          children: [
            // Top Bar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "English 🌐",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
                SizedBox(
                  height: 80,
                  child: Image(
                    image: AssetImage('assets/lamp.png'),
                  ),
                )
              ],
            ),

            const SizedBox(height: 16),

            // Top Banner
            Image.asset('assets/jothi.png', fit: BoxFit.cover),
            const SizedBox(height: 16),

            const Center(
              child: Text(
                'Sanmarka Sorpolivu    |    Maruthuvam    |    Songs',
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
            const SizedBox(height: 24),

            _buildSection(context, "Sanmarka Sorpolivu", sanmarkaImagePaths),
            const SizedBox(height: 24),

            _buildSection(context, "Maruthuvam", maruthuvamImagePaths),
            const SizedBox(height: 24),

            _buildSection(context, "Songs", songsImagePaths),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<String> images) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: images.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                child: GestureDetector(
                  onTap: () {
                    if (isLoggedIn) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const ContentPage()),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const LoginPage()),
                      );
                    }
                  },
                  child: Container(
                    width: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        images[index],
                        fit: BoxFit.contain,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
