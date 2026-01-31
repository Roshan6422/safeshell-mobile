import 'package:flutter/material.dart';

import '../ui/screens/splash_screen.dart';
import '../ui/screens/auth_login_screen.dart';
import '../ui/screens/auth_register_screen.dart';
import '../ui/screens/shell_screen.dart';
import '../ui/screens/key_setup_screen.dart';

// (Optional – later add these screens)
// import '../ui/screens/dictionary_mode_screen.dart';
// import '../ui/screens/calculator_mode_screen.dart';

class Routes {
  // Core
  static const splash = '/';
  static const login = '/login';
  static const register = '/register';
  static const keySetup = '/keySetup';
  static const shell = '/shell';

  // Optional future routes
  // static const dictionary = '/dictionary';
  // static const calculator = '/calculator';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _page(const SplashScreen());

      case login:
        return _page(const LoginScreen());

      case register:
        return _page(const RegisterScreen());

      case keySetup:
        return _page(const KeySetupScreen());

      case shell:
        return _page(const ShellScreen());

      // Optional future
      // case dictionary:
      //   return _page(const DictionaryModeScreen());
      // case calculator:
      //   return _page(const CalculatorModeScreen());

      default:
        return _page(const SplashScreen());
    }
  }

  static PageRoute _page(Widget child) {
    return MaterialPageRoute(builder: (_) => child);
  }
}
