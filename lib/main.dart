import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'config/app_routes.dart';
import 'screens/onboarding/onboarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Onboarding Demo',
      initialRoute: AppRoutes.onboarding,
      getPages: [
        GetPage(name: AppRoutes.onboarding, page: () => OnboardingScreen()),
      ],
    );
  }
}
