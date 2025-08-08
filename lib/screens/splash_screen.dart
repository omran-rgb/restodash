import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:restodashboard/account/login.dart';
import 'package:restodashboard/config.dart';
import 'package:restodashboard/home/home.dart';

class SplashScreen extends StatefulWidget {
  final bool islogining;
  const SplashScreen({super.key, required this.islogining});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/logo.png",
              width: size.width * 0.8,
            )
                .animate(
                  onComplete: (v) {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => widget.islogining
                                ? const Home()
                                : const Login()));
                  },
                )
                .fadeIn(duration: const Duration(milliseconds: 1200))
                .fadeOut(
                    delay: const Duration(seconds: 2),
                    duration: const Duration(milliseconds: 800)),
            const SizedBox(
              height: 150.0,
            ),
            Text(
              "DashBoard",
              style: TextStyle(
                  fontSize: 30,
                  color: primaryColor,
                  fontWeight: FontWeight.bold),
            )
                .animate(
                  onComplete: (v) {},
                )
                .fadeIn(duration: const Duration(milliseconds: 1200))
                .fadeOut(
                    delay: const Duration(seconds: 2),
                    duration: const Duration(milliseconds: 800)),
          ],
        ),
      ),
    );
  }
}
