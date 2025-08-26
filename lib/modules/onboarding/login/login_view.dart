import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'login_controller.dart';
import 'package:handmark_customer_app/helpers/helper.dart';
import 'package:flutter/cupertino.dart';

class LoginView extends GetView<LoginController> {
  LoginView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        top: false,
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top image with curved bottom
                Image.asset(
                  AppAssets.loginTopImage,
                  width: size.width,
                  // height: size.height * 0.32,
                  fit: BoxFit.fitWidth,
                ),

                SizedBox(height: AppValues.p24),
                // Title
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
                  child: Text(
                    'Login to Handmark',
                    style: AppTextStyle.interFont(24,
                        color: AppColors.textPrimaryColor,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: AppValues.p8),
                // Subtitle
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
                  child: Text(
                    'Please enter your mobile number to login',
                    style: AppTextStyle.interFont(
                      14,
                      color: AppColors.hex696969,
                    ),
                  ),
                ),
                SizedBox(height: AppValues.p32),

                //Email

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(AppValues.r10),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding:
                                EdgeInsets.symmetric(horizontal: AppValues.p12),
                            child: TextField(
                              keyboardType: TextInputType.emailAddress,
                              controller: controller.emmailController,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: 'Enter email address',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Obx(() => controller.emmailError.value.isEmpty
                    ? SizedBox.shrink()
                    : Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: AppValues.p24),
                        child: Text(controller.emmailError.value,
                            style: TextStyle(color: Colors.red)),
                      )),

                //Mobile Number
                // Padding(
                //   padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
                //   child: Container(
                //     height: 50,
                //     decoration: BoxDecoration(
                //       color: Colors.grey[100],
                //       borderRadius: BorderRadius.circular(AppValues.r10),
                //     ),
                //     child: Row(
                //       children: [
                //         Padding(
                //           padding:
                //               EdgeInsets.symmetric(horizontal: AppValues.p8),
                //           child: Row(
                //             children: [
                //               Image.asset(
                //                 AppAssets
                //                     .indiaLogo, // Replace with flag asset if available
                //                 width: 22,
                //                 height: 16,
                //               ),
                //               SizedBox(width: AppValues.p4),
                //               Text(
                //                 '+91',
                //                 style: AppTextStyle.interFont(14,
                //                     color: AppColors.hex2E2E2E,
                //                     fontWeight: FontWeight.w500),
                //               ),
                //               const Icon(Icons.keyboard_arrow_down_rounded),
                //             ],
                //           ),
                //         ),
                //         Container(
                //           height: 40,
                //           width: 1,
                //           color: AppColors.hex696969,
                //         ),
                //         Expanded(
                //           child: Padding(
                //             padding:
                //                 EdgeInsets.symmetric(horizontal: AppValues.p12),
                //             child: TextField(
                //               keyboardType: TextInputType.phone,
                //               controller: controller.mobileNumberController,
                //               decoration: InputDecoration(
                //                 border: InputBorder.none,
                //                 hintText: 'Mobile number',
                //               ),
                //             ),
                //           ),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
                // Obx(() => controller.mobileError.value.isEmpty
                //     ? SizedBox.shrink()
                //     : Padding(
                //         padding:
                //             EdgeInsets.symmetric(horizontal: AppValues.p24),
                //         child: Text(controller.mobileError.value,
                //             style: TextStyle(color: Colors.red)),
                //       )),

                SizedBox(height: AppValues.p15),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(AppValues.r10),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding:
                                EdgeInsets.symmetric(horizontal: AppValues.p12),
                            child: Obx(
                              () => TextField(
                                obscureText: controller.obscurePassword.value,
                                controller: controller.passwordController,
                                decoration: InputDecoration(
                                  hintText: 'Enter Password',
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      controller.obscurePassword.value
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                    ),
                                    onPressed: () {
                                      controller.obscurePassword.toggle();
                                    },
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                  filled: true,
                                  fillColor: const Color(0xFFF2F2F2),
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 0,
                                    horizontal: 0,
                                  ),
                                ),
                              ),
                            ),
                            // child: TextField(
                            //   keyboardType: TextInputType.phone,
                            //   controller: controller.passwordController,
                            //   decoration: InputDecoration(
                            //     border: InputBorder.none,
                            //     hintText: 'Password',
                            //   ),
                            // ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Obx(() => controller.passwordError.value.isEmpty
                    ? SizedBox.shrink()
                    : Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: AppValues.p24),
                        child: Text(controller.passwordError.value,
                            style: TextStyle(color: Colors.red)),
                      )),

                SizedBox(height: AppValues.p53),
                // Continue to Login button
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
                  child: SizedBox(
                    width: double.infinity,
                    height: 47,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryThemeColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppValues.r10),
                        ),
                      ),
                      onPressed: controller.continueToLogin,
                      child: Text(
                        'Continue to Login',
                        style: AppTextStyle.interFont(16,
                            color: Colors.white, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: AppValues.p16),
                // Terms and conditions
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
                  child: RichText(
                    text: TextSpan(
                      style: AppTextStyle.interFont(14,
                          color: AppColors.hex5C5C5C),
                      children: [
                        const TextSpan(
                            text: 'By continuing, you agree to Handmark '),
                        TextSpan(
                          text: 'Conditions of Use',
                          style:
                              AppTextStyle.interFont(14, color: Colors.black),
                        ),
                        const TextSpan(text: ' and '),
                        TextSpan(
                          text: 'Privacy Notice.',
                          style:
                              AppTextStyle.interFont(14, color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: AppValues.p43),
                // New to Handmark
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
                  child: Text(
                    'New to Handmark',
                    style: AppTextStyle.interFont(
                      14,
                      color: AppColors.primaryThemeColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: AppValues.p8),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[400]!),
                      borderRadius: BorderRadius.circular(AppValues.r10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Create your ',
                            style: AppTextStyle.interFont(
                              14,
                              color: AppColors.hex5C5C5C,
                            )),
                        Text('Handmark',
                            style: AppTextStyle.interFont(14,
                                color: AppColors.primaryThemeColor,
                                fontWeight: FontWeight.bold)),
                        Text(' account',
                            style: AppTextStyle.interFont(
                              14,
                              color: AppColors.hex5C5C5C,
                            )),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: AppValues.p24),
                // Or do it via other accounts
                Row(
                  children: [
                    Expanded(
                        child: Divider(
                      indent: 24,
                      endIndent: 8,
                      color: AppColors.hex2E2E2E,
                    )),
                    Text('or do it via other accounts',
                        style: AppTextStyle.interFont(9,
                            color: AppColors.hex2E2E2E,
                            fontWeight: FontWeight.w500)),
                    Expanded(
                        child: Divider(
                            indent: 8,
                            endIndent: 24,
                            color: AppColors.hex2E2E2E)),
                  ],
                ),
                const SizedBox(height: 18),
                // Social login buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      AppAssets.signInGoogle,
                      height: 37,
                      fit: BoxFit.fill,
                    ),
                    SizedBox(width: AppValues.p23),
                    Image.asset(
                      AppAssets.signInApple,
                      height: 37,
                      fit: BoxFit.fill,
                    ),
                    SizedBox(width: AppValues.p24),
                    Image.asset(
                      AppAssets.signInFacebook,
                      height: 37,
                      fit: BoxFit.fill,
                    ),
                  ],
                ),
                SizedBox(height: AppValues.p32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// // Custom clipper for curved bottom image
// class _CurvedBottomClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     Path path = Path();
//     path.lineTo(0, size.height - 40);
//     path.quadraticBezierTo(
//       size.width / 2,
//       size.height,
//       size.width,
//       size.height - 40,
//     );
//     path.lineTo(size.width, 0);
//     path.close();
//     return path;
//   }

//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// }

// Social icon button widget
class _SocialIconButton extends StatelessWidget {
  final IconData icon;
  const _SocialIconButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 28,
      backgroundColor: Colors.white,
      child: Icon(icon, size: 32, color: Colors.black),
    );
  }
}
