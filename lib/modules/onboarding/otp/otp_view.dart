import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'otp_controller.dart';
import 'package:handmark_customer_app/helpers/helper.dart';
import 'package:flutter/cupertino.dart';

class OtpView extends GetView<OtpController> {
  OtpView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.navigavtionColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          child: Icon(
            Icons.arrow_back,
            color: AppColors.primaryThemeColor,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: false,
        title: Text(
          'Enter OTP',
          style: AppTextStyle.interFont(
            24,
            color: AppColors.textPrimaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: AppValues.p40),
                      // // Title
                      // Text(
                      //   'Enter OTP',
                      //   style: AppTextStyle.interFont(
                      //     28,
                      //     color: AppColors.textPrimaryColor,
                      //     fontWeight: FontWeight.bold,
                      //   ),
                      // ),

                      // const SizedBox(height: 8),

                      // Instructions
                      Text(
                        'Please Enter The OTP Sent to',
                        style: AppTextStyle.interFont(
                          16,
                          color: AppColors.hex696969,
                        ),
                      ),

                      SizedBox(height: AppValues.p4),

                      // Phone number with edit icon
                      Row(
                        children: [
                          Text(
                            '+91 - 9522352325',
                            style: AppTextStyle.interFont(
                              16,
                              color: AppColors.textPrimaryColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: AppValues.p8),
                          GestureDetector(
                            onTap: controller.changePhoneNumber,
                            child: Icon(
                              Icons.edit,
                              size: 16,
                              color: AppColors.primaryThemeColor,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: AppValues.p40),

                      // OTP Input Fields
                      Column(
                        children: [
                          Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: List.generate(4, (index) {
                                return Obx(() {
                                  final isActive =
                                      controller.hasFocusList[index].value;
                                  final hasValue =
                                      controller.hasValueList[index].value;

                                  // bool isActive =
                                  //     controller.focusNodes[index].hasFocus;
                                  // bool hasValue = controller
                                  //     .otpControllers[index].text.isNotEmpty;

                                  return GestureDetector(
                                    onTap: () => controller.focusNodes[index]
                                        .requestFocus(),
                                    child: Container(
                                      width: 60,
                                      height: 60,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: isActive /*|| hasValue*/
                                              ? AppColors.primaryThemeColor
                                              : Colors.grey[300]!,
                                          width: 2,
                                        ),
                                        color: Colors.white,
                                      ),
                                      child: Center(
                                        child: TextField(
                                          cursorColor: Colors.transparent,
                                          controller:
                                              controller.otpControllers[index],
                                          focusNode:
                                              controller.focusNodes[index],
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          style: AppTextStyle.interFont(
                                            20,
                                            color: AppColors.textPrimaryColor,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          decoration: const InputDecoration(
                                            border: InputBorder.none,
                                            counterText: '',
                                          ),
                                          onChanged: (value) => controller
                                              .onOtpChanged(value, index),
                                          inputFormatters: [
                                            FilteringTextInputFormatter
                                                .digitsOnly,
                                            LengthLimitingTextInputFormatter(1),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                  // });
                                });
                              })),
                          SizedBox(height: AppValues.p20),

                          // Resend Code
                          Align(
                            alignment: Alignment.centerRight,
                            child: Obx(() => GestureDetector(
                                  onTap: controller.canResend.value
                                      ? controller.resendOtp
                                      : null,
                                  child: Text(
                                    controller.canResend.value
                                        ? 'Resend Code'
                                        : 'Resend Code (${controller.resendTimer.value}s)',
                                    style: AppTextStyle.interFont(
                                      14,
                                      color: controller.canResend.value
                                          ? AppColors.primaryThemeColor
                                          : Colors.grey,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                )),
                          )
                        ],
                      ),

                      SizedBox(height: AppValues.p40),

                      // Did not receive code text
                      Center(
                        child: Text(
                          'Did not receive the code?',
                          style: AppTextStyle.interFont(
                            14,
                            color: AppColors.hex696969,
                          ),
                        ),
                      ),

                      SizedBox(height: AppValues.p20),

                      // Verify Button
                      Obx(() => SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryThemeColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(AppValues.r10),
                                ),
                                elevation: 0,
                              ),
                              onPressed: controller.isLoading.value
                                  ? null
                                  : controller.verifyOtp,
                              child: controller.isLoading.value
                                  ? SizedBox(
                                      width: AppValues.p20,
                                      height: AppValues.p20,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Text(
                                      'Verify',
                                      style: AppTextStyle.interFont(
                                        16,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                            ),
                          )),

                      SizedBox(height: AppValues.p16),

                      // Change Number text
                      Center(
                        child: RichText(
                          text: TextSpan(
                            style: AppTextStyle.interFont(
                              14,
                              color: AppColors.hex696969,
                            ),
                            children: [
                              const TextSpan(text: 'Is the email incorrect? '),
                              WidgetSpan(
                                child: GestureDetector(
                                  onTap: controller.changePhoneNumber,
                                  child: Text(
                                    'Change Number',
                                    style: AppTextStyle.interFont(
                                      14,
                                      color: AppColors.primaryThemeColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: AppValues.p40),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNumberKey(String number, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey[100],
        ),
        child: Center(
          child: Text(
            number,
            style: AppTextStyle.interFont(
              20,
              color: AppColors.textPrimaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSpecialKey(String symbol, VoidCallback onPressed,
      {bool isBackspace = false, bool isEnter = false}) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isBackspace || isEnter ? Colors.grey[300] : Colors.grey[100],
        ),
        child: Center(
          child: isBackspace
              ? const Icon(Icons.backspace_outlined,
                  color: Colors.white, size: 24)
              : isEnter
                  ? const Icon(Icons.arrow_forward,
                      color: Colors.white, size: 24)
                  : Text(
                      symbol,
                      style: AppTextStyle.interFont(
                        16,
                        color: AppColors.textPrimaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
        ),
      ),
    );
  }
}
