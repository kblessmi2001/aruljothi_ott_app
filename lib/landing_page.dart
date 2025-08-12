import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'home_page.dart'; // Make sure this path is correct

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  @override
  void initState() {
    super.initState();
    // Navigate to HomePage after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) =>  HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Lamp Image
            Image.asset('assets/lamp.png', height: 450),
            const SizedBox(height: 40),
            // Loading Spinner
            const SizedBox(
              height: 80,
              width: 80,
              child: LoadingIndicator(
                indicatorType: Indicator.ballSpinFadeLoader,
                colors: [Colors.yellow],
                strokeWidth: 2,
                backgroundColor: Colors.black,
                pathBackgroundColor: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
