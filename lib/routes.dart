import 'package:flutter/material.dart';
import 'package:shopping_app/screens/welcome.dart';
import 'package:shopping_app/screens/signup.dart';
import 'package:shopping_app/screens/signin.dart';
import 'package:shopping_app/screens/shopping.dart';

class AppRoutes {
  static const String welcome = '/',
      signup = '/signup',
      signin = '/signin',
      shopping = '/shopping';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      welcome: (context) => WelcomeScreen(),
      signup: (context) => SignUpScreen(),
      signin: (context) => SignInScreen(),
      shopping: (context) => ShoppingScreen(),
    };
  }
}
