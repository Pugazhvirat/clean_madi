import 'package:clean_madi/common/helper/navigator/app_navigator.dart';
import 'package:clean_madi/core/configs/assets/app_vectors.dart';
import 'package:clean_madi/presentation/auth/page/login_page.dart';
import 'package:flutter/material.dart';

class OnboardingScreen3 extends StatelessWidget {
  const OnboardingScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 343,
            left: -6,
            child: SizedBox(
              width: 402,
              height: 211,
              child: Image.asset(
                AppVectors.thirdpage,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const Positioned(
            top: 580,
            left: 0,
            right: 0,
            child: Text(
              "Welcome to the app",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: "Chillax",
                fontWeight: FontWeight.w700,
                fontSize: 20,
                height: 1.0,
                letterSpacing: 0,
                color: Colors.black,
              ),
            ),
          ),
          const Positioned(
            top: 620,
            left: 40,
            right: 40,
            child: Text(
              "Your trusted partner for fast, reliable, and professional cleaning services.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: "Chillax",
                fontWeight: FontWeight.w400,
                fontSize: 14,
                height: 1.0,
                letterSpacing: 0,
                color: Colors.black,
              ),
            ),
          ),
          Positioned(
            bottom: 80,
            left: 50,
            right: 50,
            child: SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  AppNavigator.pushAndRemove(context, LoginPage());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF072D66),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),
                child: const Text(
                  "Get Started",
                  style: TextStyle(
                    fontFamily: "Chillax",
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
