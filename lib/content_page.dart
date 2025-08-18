import 'package:flutter/material.dart';

class ContentPage extends StatelessWidget {
  const ContentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Content"),
      ),
      body: const Center(
        child: Text("You are logged in! 🎉",
            style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
