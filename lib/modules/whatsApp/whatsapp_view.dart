import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

import 'whatsapp_controller.dart';

class WhatsAppTabView extends GetView<WhatsAppTabController> {
  const WhatsAppTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Center(
        child: Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 30.0), // Adjust as needed
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Image.asset(
                AppAssets.whatsAppContactHandMMark,
                width: 206,
                fit: BoxFit.fitWidth,
              ),
              const SizedBox(height: AppValues.p24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'HandMark Buyer',
                    style: AppTextStyle.interFont(
                      AppValues.f32,
                      fontWeight: FontWeight.w600,
                      color: Colors.black, // Replace with your AppColors
                    ),
                  ),
                  const SizedBox(width: AppValues.p8),
                  Image.asset(
                    AppAssets.handmmarkVerified,
                    width: AppValues.p23,
                    fit: BoxFit.fitWidth,
                  ),
                ],
              ),
              // Chat description
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppValues.p23),
                child: Text(
                  'Chat with us on WhatsApp for\nqueries and orders',
                  textAlign: TextAlign.center,
                  style: AppTextStyle.interFont(
                    AppValues.f20,
                    color: AppColors
                        .textPrimaryColor, // Replace with your AppColors
                  ),
                ),
              ),
              // Continue to Chat Button
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.75,
                height: 68,
                child: ElevatedButton(
                  onPressed: () {
                    // Add your WhatsApp redirection logic here
                    print('Continue to Chat with WhatsApp');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(
                        0xFF38765D), // WhatsApp Green, replace with your AppColors
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(34),
                    ),
                  ),
                  child: Text(
                    'Continue to Chat',
                    style: AppTextStyle.interFont(
                      AppValues.f20,
                      color:
                          AppColors.whiteColor, // Replace with your AppColors
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 50),
              // See FAQs link
              TextButton(
                onPressed: () {
                  // Add navigation to FAQs here
                  print('See FAQs before chatting');
                },
                child: Text(
                  'See FAQs before chatting',
                  style: AppTextStyle.interFont(
                    AppValues.f16,
                    color: AppColors
                        .textPrimaryColor, // Replace with your AppColors
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
