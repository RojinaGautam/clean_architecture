import 'package:clean_architecture/app/theme/app_theme.dart';
import 'package:clean_architecture/features/splash/presentation/pages/splash_view.dart';
import 'package:flutter/material.dart';


class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FreshCart',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashView (),
    );
  }
}