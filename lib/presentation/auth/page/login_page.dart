import 'package:clean_madi/common/helper/navigator/app_navigator.dart';
import 'package:clean_madi/core/configs/assets/app_vectors.dart';
import 'package:clean_madi/presentation/auth/page/register_page.dart';
import 'package:clean_madi/presentation/home/home.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  final Color primaryColor = const Color(0xFF073477);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.only(top: 50),
            child: Column(children: [
              const SizedBox(height: 80),
              Text(
                "Login",
                style: TextStyle(
                  fontFamily: 'Chillax',
                  fontWeight: FontWeight.w600,
                  fontSize: 28,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 47),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Email Address",
                    style: TextStyle(
                      fontFamily: 'Chillax',
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                      height: 1.0,
                      color: primaryColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Container(
                width: 298,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(color: primaryColor, width: 2),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    style: TextStyle(
                      fontFamily: 'Chillax',
                      fontSize: 14,
                    ),
                    decoration: const InputDecoration(
                      hintText: "hello@example.com",
                      border: InputBorder.none,
                      hintStyle: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 47),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Password",
                      style: TextStyle(
                        fontFamily: 'Chillax',
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                        height: 1.0,
                        color: primaryColor,
                      ),
                    ),
                    Text(
                      "Forgot Password?",
                      style: TextStyle(
                        fontFamily: 'Chillax',
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                        height: 1.0,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Container(
                width: 298,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(color: primaryColor, width: 2),
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "• • • • • • • • • • • • • • •",
                      hintStyle: TextStyle(
                        color: Colors.grey,
                      ),
                      suffixIcon: Icon(
                        Icons.visibility,
                        color: Colors.grey,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 47),
                child: Row(
                  children: [
                    SizedBox(
                      width: 18,
                      height: 18,
                      child: Checkbox(
                        value: true,
                        onChanged: (_) {},
                        activeColor: primaryColor,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "Keep me signed in",
                      style: TextStyle(
                        fontFamily: 'Chillax',
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                        height: 1.0,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: 298,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    AppNavigator.pushAndRemove(context, CleanHomePage());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(60),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Login",
                    style: TextStyle(
                      fontFamily: 'Chillax',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 60, height: 1, color: Colors.grey.shade300),
                  const SizedBox(width: 10),
                  Text(
                    "or sign in with",
                    style: TextStyle(
                      fontFamily: 'Chillax',
                      fontSize: 11,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(width: 60, height: 1, color: Colors.grey.shade300),
                ],
              ),
              const SizedBox(height: 25),
              Container(
                width: 298,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(60),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 50,
                      child: Image.asset(
                        AppVectors.googleicon,
                        fit: BoxFit.contain,
                      ),
                    ),
                    Text(
                      "Continue with Google",
                      style: TextStyle(
                        fontFamily: 'Chillax',
                        fontWeight: FontWeight.w600,
                        fontSize: 17,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  AppNavigator.pushAndRemove(context, RegisterPage());
                },
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  backgroundColor: Colors.white,
                ),
                child: Text(
                  "Create an account",
                  style: TextStyle(
                    fontFamily: 'Chillax',
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: primaryColor,
                  ),
                ),
              )
            ]),
          ),
        ),
      ),
    );
  }
}
