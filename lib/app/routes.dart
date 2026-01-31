import 'package:flutter/material.dart';
import '../ui/screens/splash_screen.dart';
import '../ui/screens/auth_login_screen.dart';
import '../ui/screens/auth_register_screen.dart';
import '../ui/screens/shell_screen.dart';

class Routes {
  static const splash = '/';
  static const login = '/login';
  static const register = '/register';
  static const shell = '/shell';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _page(const SplashScreen());
      case login:
        return _page(const LoginScreen());
      case register:
        return _page(const RegisterScreen());
      case shell:
        return _page(const ShellScreen());
      default:
        return _page(const SplashScreen());
    }
  }

  static PageRoute _page(Widget child) {
    return MaterialPageRoute(builder: (_) => child);
  }
}
