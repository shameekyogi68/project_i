import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../config/app_routes.dart';

class OnboardingController extends GetxController {
  var currentPage = 0.obs;
  final pageController = PageController();

  void nextPage() {
    if (currentPage.value < 3) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Get.offAllNamed(AppRoutes.phoneVerification);
    }
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }
}
