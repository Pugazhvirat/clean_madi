import 'package:clean_madi/common/helper/navigator/app_navigator.dart';
import 'package:clean_madi/core/configs/assets/app_vectors.dart';
import 'package:clean_madi/presentation/auth/page/login_page.dart';
import 'package:clean_madi/presentation/splash/pages/onboardingscreen3.dart';
import 'package:flutter/material.dart';

class OnboardingScreen2 extends StatelessWidget {
  const OnboardingScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 40,
            right: 20,
            child: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              },
              child: Text(
                "Skip",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF073477),
                  fontSize: 16,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
          Positioned(
            top: 351,
            left: 91,
            child: Container(
              width: 208,
              height: 208,
              alignment: Alignment.center,
              child: Image.asset(
                AppVectors.secondpage,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const Positioned(
            top: 580,
            left: 0,
            right: 0,
            child: Text(
              "Professional results every time.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: "Chillax",
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
            ),
          ),
          const Positioned(
            top: 620,
            left: 40,
            right: 40,
            child: Text(
              "Experience spotless spaces with our vetted cleaning experts We guarantee satisfaction with every service.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: "Chillax",
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ),
          Positioned(
            top: 750,
            left: 136,
            child: SizedBox(
              width: 118,
              height: 44.3609,
              child: ElevatedButton(
                onPressed: () {
                  AppNavigator.pushAndRemove(context, OnboardingScreen3());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF072D66),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                  padding: EdgeInsets.zero,
                ),
                child: Center(
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: const Text(
                          "Next",
                          style: TextStyle(
                            fontFamily: "Chillax",
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 1),
                      Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: Container(
                          width: 35,
                          height: 35,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.arrow_forward,
                              size: 25,
                              color: Color(0xFF072D66),
                            ),
                          ),
                        ),
                      ),
                    ],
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
