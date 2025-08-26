import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';

import 'package:handmark_customer_app/app_routes.dart';
import '../../../base/base_controller.dart';

// Added for Timer

class OtpController extends BaseController {
  final TextEditingController otpController = TextEditingController();
  final List<TextEditingController> otpControllers = List.generate(
    4,
    (index) => TextEditingController(),
  );

  final List<FocusNode> focusNodes = List.generate(
    4,
    (index) => FocusNode(),
  );

  RxList<RxBool> hasFocusList = List.generate(4, (_) => false.obs).obs;
  RxList<RxBool> hasValueList = List.generate(4, (_) => false.obs).obs;

  RxString otp = ''.obs;
  RxBool isLoading = false.obs;
  RxBool canResend = true.obs;
  RxInt resendTimer = 30.obs;

  @override
  void onInit() {
    super.onInit();
    setupOtpListeners();
  }

  @override
  void onClose() {
    otpController.dispose();
    for (var controller in otpControllers) {
      controller.dispose();
    }
    for (var node in focusNodes) {
      node.dispose();
    }
    super.onClose();
  }

  void setupOtpListeners() {
    for (int i = 0; i < 4; i++) {
      focusNodes[i].addListener(() {
        hasFocusList[i].value = focusNodes[i].hasFocus;
        print('hasFocusList -> $hasFocusList');
      });

      otpControllers[i].addListener(() {
        hasValueList[i].value = otpControllers[i].text.isNotEmpty;
        print('hasValueList -> $hasValueList');

        String value = otpControllers[i].text;
        if (value.length == 1) {
          otp.value += value;
          if (i < 3) {
            focusNodes[i + 1].requestFocus();
          }
        } else if (value.isEmpty && i > 0) {
          otp.value = otp.value.substring(0, otp.value.length - 1);
          focusNodes[i - 1].requestFocus();
        }
      });
    }
  }

  void onOtpChanged(String value, int index) {
    if (value.length == 1) {
      if (index < 3) {
        Future.delayed(Duration(milliseconds: 50), () {
          focusNodes[index + 1].requestFocus(); // small delay helps
        });
      }
    } else if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }
  }

  void onKeypadPressed(String value) {
    int currentIndex = getCurrentEmptyIndex();
    if (currentIndex < 4) {
      otpControllers[currentIndex].text = value;
      if (currentIndex < 3) {
        focusNodes[currentIndex + 1].requestFocus();
      }
    }
  }

  void onBackspacePressed() {
    int currentIndex = getCurrentFilledIndex();
    if (currentIndex >= 0) {
      otpControllers[currentIndex].clear();
      if (currentIndex > 0) {
        focusNodes[currentIndex - 1].requestFocus();
      }
    }
  }

  int getCurrentEmptyIndex() {
    for (int i = 0; i < 4; i++) {
      if (otpControllers[i].text.isEmpty) {
        return i;
      }
    }
    return 4;
  }

  int getCurrentFilledIndex() {
    for (int i = 3; i >= 0; i--) {
      if (otpControllers[i].text.isNotEmpty) {
        return i;
      }
    }
    return -1;
  }

  Future<void> verifyOtp() async {
    Get.offAllNamed(AppRoutes.mainTab);
    return;
    if (otp.value.length != 4) {
      Get.snackbar(
        'Error',
        'Please enter complete OTP',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // TODO: Replace with actual API call
      // bool success = await authService.verifyOtp(otp.value);

      // For now, simulate success
      bool success = true;

      if (success) {
        Get.snackbar(
          'Success',
          'OTP verified successfully',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        // Navigate to home or next screen
        // Get.offAllNamed(AppRoutes.home);
      } else {
        Get.snackbar(
          'Error',
          'Invalid OTP. Please try again.',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong. Please try again.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resendOtp() async {
    if (!canResend.value) return;

    canResend.value = false;
    resendTimer.value = 30;

    try {
      // TODO: Replace with actual API call
      // await authService.resendOtp();

      Get.snackbar(
        'Success',
        'OTP resent successfully',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // Start countdown timer
      Timer.periodic(const Duration(seconds: 1), (timer) {
        if (resendTimer.value > 0) {
          resendTimer.value--;
        } else {
          canResend.value = true;
          timer.cancel();
        }
      });
    } catch (e) {
      canResend.value = true;
      Get.snackbar(
        'Error',
        'Failed to resend OTP. Please try again.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void changePhoneNumber() {
    Get.back();
  }

  void goBack() {
    Get.back();
  }
}
