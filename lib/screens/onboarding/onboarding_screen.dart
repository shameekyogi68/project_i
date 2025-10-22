import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/onboarding_controller.dart';
import '../../widgets/onboarding_card.dart';
import '../../widgets/app_button.dart';
import '../../config/app_colors.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  final controller = Get.put(OnboardingController());

  final onboardingData = [
    {
      'title': 'Hire Local Experts',
      'desc': 'Get help around the house from trusted professionals',
      'img': 'assets/images/onboarding1.png',
    },
    {
      'title': 'Discover Trusted Local Services',
      'desc': 'Search from variety of services to suit your needs',
      'img': 'assets/images/onboarding2.png',
    },
    {
      'title': 'Fast & Easy Booking',
      'desc': 'Book a professional with just a few taps',
      'img': 'assets/images/onboarding3.png',
    },
    {
      'title': 'Connect You with Professionals',
      'desc': 'Easily find skilled experts right on your neighborhood',
      'img': 'assets/images/onboarding4.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                onPageChanged: controller.onPageChanged,
                itemCount: onboardingData.length,
                itemBuilder: (_, index) {
                  final item = onboardingData[index];
                  return OnboardingCard(
                    title: item['title']!,
                    description: item['desc']!,
                    imagePath: item['img']!,
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(onboardingData.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width:
                  controller.currentPage.value == index ? 20 : 8,
                  decoration: BoxDecoration(
                    color: controller.currentPage.value == index
                        ? AppColors.primaryBlue
                        : Colors.grey[400],
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            )),
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
              child: AppButton(
                text: controller.currentPage.value == 3
                    ? 'Get Started'
                    : 'Next',
                onPressed: controller.nextPage,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
