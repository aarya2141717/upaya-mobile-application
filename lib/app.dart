import 'package:flutter/material.dart';

import 'constants/app_colors.dart';
import 'pages/splash_page.dart';

class UpayaApp extends StatelessWidget {
  const UpayaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UPAYA',

      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        fontFamily: 'Roboto',
      ),

      home: const SplashPage(),
    );
  }
}
