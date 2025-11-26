import 'package:clean_madi/common/helper/navigator/app_navigator.dart';
import 'package:clean_madi/core/configs/assets/app_vectors.dart';
import 'package:clean_madi/presentation/home/home.dart';
import 'package:clean_madi/presentation/splash/bloc/splash_cubit.dart';
import 'package:clean_madi/presentation/splash/bloc/splash_state.dart';
import 'package:clean_madi/presentation/splash/pages/onboardingscreen1.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        if (state is UnAuthenticated) {
          AppNavigator.pushReplacement(context, OnboardingScreen());
        }
        if (state is Authenticated) {
          AppNavigator.pushReplacement(context, CleanHomePage());
        }
      },
      child: Scaffold(body: Center(child: Image.asset(AppVectors.appLogo))),
    );
  }
}
