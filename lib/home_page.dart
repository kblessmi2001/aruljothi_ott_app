import 'package:flutter/material.dart';
import 'download_page.dart';
import 'login_page.dart';
import 'content_page.dart';
import 'profile_page.dart';
import 'user_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // Simulate authentication status
  bool isLoggedIn = false; // 🔹 Change this to true to test logged-in flow

  late final UserModel _user = UserModel(
    name: "Bless K",
    email: "bless@example.com",
    imageUrl:
    "https://static.vecteezy.com/system/resources/previews/032/176/191/non_2x/business-avatar-profile-black-icon-man-of-user-symbol-in-trendy-flat-style-isolated-on-male-profile-people-diverse-face-for-social-network-or-web-vector.jpg",
  );

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      _buildHomeContent(), // Home
      const Center(child: Text("TV Page", style: TextStyle(color: Colors.white))),
      const DownloadPage(), // ✅ Use your separate DownloadPage
      ProfilePage(user: _user), // ✅ Pass UserModel here
    ];
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: _pages[_selectedIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Theme(
            data: Theme.of(context).copyWith(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
            ),
            child: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.black,
              selectedItemColor: Colors.orange,
              unselectedItemColor: Colors.white,
              currentIndex: _selectedIndex,
              onTap: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                BottomNavigationBarItem(icon: Icon(Icons.tv), label: 'TV'),
                BottomNavigationBarItem(icon: Icon(Icons.download), label: 'Download'),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ------------------- HOME CONTENT -------------------
  Widget _buildHomeContent() {
    final sanmarkaImagePaths = [
      'assets/jothi.png',
      'assets/jothi.png',
      'assets/jothi.png',
      'assets/jothi.png',
      'assets/jothi.png',
    ];

    final maruthuvamImagePaths = [
      'assets/jothi.png',
      'assets/jothi.png',
      'assets/jothi.png',
      'assets/jothi.png',
    ];

    final songsImagePaths = [
      'assets/jothi.png',
      'assets/jothi.png',
      'assets/jothi.png',
      'assets/jothi.png',
    ];

    return SafeArea(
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

          _buildSection("Sanmarka Sorpolivu", sanmarkaImagePaths),
          const SizedBox(height: 24),

          _buildSection("Maruthuvam", maruthuvamImagePaths),
          const SizedBox(height: 24),

          _buildSection("Songs", songsImagePaths),
        ],
      ),
    );
  }

  // ------------------- SECTION BUILDER -------------------
  Widget _buildSection(String title, List<String> images) {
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
                          builder: (context) => const ContentPage(),
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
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
