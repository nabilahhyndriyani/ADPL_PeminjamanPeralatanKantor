import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'views/splash_screen.dart';

void main() {
  runApp(
    const MyApp(),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({
    super.key,

  });
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:false,
      title:"Peminjaman Peralatan Kantor",
      theme:AppTheme.light,
      home:const SplashScreen(),
    );
  }
}