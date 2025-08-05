import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'tutorial_controller.dart';
import '../../../helpers/helper.dart';

class TutorialView extends GetView<TutorialController> {
  const TutorialView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              AppAssets.tutorialBg,
              fit: BoxFit.cover,
            ),
          ),
          // Gradient overlay for better text readability
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.3),
                    Colors.black.withOpacity(0.6),
                  ],
                ),
              ),
            ),
          ),
          // Content
          SafeArea(
            child: Column(
              children: [
                // Skip button
                // Align(
                //   alignment: Alignment.topRight,
                //   child: Padding(
                //     padding: const EdgeInsets.all(20.0),
                //     child: TextButton(
                //       onPressed: controller.skipTutorial,
                //       child: Text(
                //         'Skip',
                //         style: TextStyle(
                //           color: Colors.white,
                //           fontSize: 16,
                //           fontWeight: FontWeight.w500,
                //         ),
                //       ),
                //     ),
                //   ),
                // ),
                // PageView content
                Expanded(
                  child: PageView.builder(
                    controller: controller.pageController,
                    onPageChanged: controller.onPageChanged,
                    itemCount: controller.tutorialSlides.length,
                    itemBuilder: (context, index) {
                      final slide = controller.tutorialSlides[index];
                      return Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: AppValues.p10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Title
                            Text(
                              slide['title']!,
                              textAlign: TextAlign.center,
                              style: AppTextStyle.interFont(22,
                                  color: AppColors.whiteColor,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: AppValues.p70),
                            // Description
                            Text(
                              slide['description']!,
                              textAlign: TextAlign.center,
                              style: AppTextStyle.interFont(16,
                                  color: AppColors.whiteColor,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                // Bottom section with pagination and button
                Padding(
                  padding: EdgeInsets.all(AppValues.p40),
                  child: Column(
                    children: [
                      // Pagination indicators
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          controller.tutorialSlides.length,
                          (index) => Obx(() => Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: AppValues.p4),
                                width: index == controller.currentPage.value
                                    ? 24
                                    : 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: index == controller.currentPage.value
                                      ? AppColors.primaryThemeColor
                                      : Colors.white,
                                  borderRadius:
                                      BorderRadius.circular(AppValues.r4),
                                ),
                              )),
                        ),
                      ),
                      SizedBox(height: AppValues.p40),
                      // Next/Start button
                      Obx(() => Align(
                            alignment: Alignment.centerRight,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                    BorderRadius.circular(AppValues.r25),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius:
                                      BorderRadius.circular(AppValues.r25),
                                  onTap: controller.nextPage,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: AppValues.p30,
                                      vertical: AppValues.p15,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          controller.isLastPage.value
                                              ? 'Start'
                                              : 'Next',
                                          style: AppTextStyle.interFont(16,
                                              color: AppColors.text,
                                              fontWeight: FontWeight.w500),
                                        ),
                                        SizedBox(width: AppValues.p8),
                                        const Icon(
                                          Icons.arrow_forward,
                                          color: Colors.black,
                                          size: 20,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          )),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
