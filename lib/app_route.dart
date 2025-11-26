import 'package:flutter/material.dart';
import 'package:swastik/IdentityCardView.dart';
import 'package:swastik/home_page.dart';
import 'package:swastik/IdentityCardView.dart';
import 'package:swastik/login_screen.dart';
import 'package:swastik/signupscreen.dart';

class AppRoute {
  AppRoute._();

  static const String identityCard = '/identityCard';
  static const String login = '/login';
  static const String home = '/home';
  static const String signup = '/signup';

  static getAppRoutes() => {
    identityCard: (context) => const IdentityCardView(),
    home: (context) => const HomePage(),
    login: (context) => const LoginScreen(),
    signup: (context) => const SignupScreen(),
  };
}