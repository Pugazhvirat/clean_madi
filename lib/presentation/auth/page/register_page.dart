import 'package:clean_madi/common/helper/navigator/app_navigator.dart';
import 'package:clean_madi/core/configs/assets/app_vectors.dart';
import 'package:clean_madi/presentation/auth/page/login_page.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 45),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 100),
              Text(
                'Create an  account',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: "Chillax",
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  height: 1,
                  color: Color(0xFF073477),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Welcome back to the app',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: "Chillax",
                  fontWeight: FontWeight.w300,
                  fontSize: 15,
                  height: 1,
                  color: Color(0xFF073477),
                ),
              ),
              const SizedBox(height: 40),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Name",
                  style: TextStyle(
                    fontFamily: "Chillax",
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    height: 1,
                    color: Color(0xFF073477),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: 298,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(
                    color: Color(0xFF073477),
                  ),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 20),
                    border: InputBorder.none,
                    hintText: "hello example",
                    hintStyle: TextStyle(
                      fontFamily: "Chillax",
                      fontWeight: FontWeight.w400,
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Email Address",
                  style: TextStyle(
                    fontFamily: "Chillax",
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    color: Color(0xFF073477),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: 298,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(
                    color: Color(0xFF073477),
                  ),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 20),
                    border: InputBorder.none,
                    hintText: "hello@example.com",
                    hintStyle: TextStyle(
                      fontFamily: "Chillax",
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Password",
                  style: TextStyle(
                    fontFamily: "Chillax",
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    color: Color(0xFF073477),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: 298,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(
                    color: Color(0xFF073477),
                  ),
                ),
                child: TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 50, vertical: 10),
                    border: InputBorder.none,
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(right: 16.0),
                      child: Icon(
                        Icons.visibility,
                        size: 25,
                        color: Colors.grey,
                      ),
                    ),
                    hintText: "• • • • • • • • • • • • • • •",
                    hintStyle: TextStyle(
                      fontFamily: "Chillax",
                      fontWeight: FontWeight.w400,
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 30.0),
                    child: Text(
                      "By continuing,you agree to our terms of service",
                      style: TextStyle(
                        fontFamily: "Chillax",
                        fontWeight: FontWeight.w300,
                        fontSize: 10,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  Checkbox(value: true, onChanged: (_) {}),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                width: 298,
                height: 50,
                decoration: BoxDecoration(
                  color: Color(0xFF073477),
                  borderRadius: BorderRadius.circular(60),
                ),
                child: Center(
                  child: Text(
                    "Sign up",
                    style: TextStyle(
                      fontFamily: "Chillax",
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Row(
                children: const [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      "or sign up with",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 30),
              Container(
                width: 298,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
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
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: TextStyle(
                      fontFamily: "Chillax",
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                      height: 1,
                      color: Color(0xFF073477),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      AppNavigator.pushAndRemove(context, LoginPage());
                    },
                    child: Text(
                      "Sign in here",
                      style: TextStyle(
                        fontFamily: "Chillax",
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: Color(0xFF073477),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
