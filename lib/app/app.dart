import 'package:flutter/material.dart';
import 'routes.dart';
import 'theme.dart';

class SafeShellApp extends StatelessWidget {
  const SafeShellApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafeShell',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.dark, // change to ThemeMode.system if you want
      initialRoute: Routes.splash,
      onGenerateRoute: Routes.onGenerateRoute,
    );
  }
}
