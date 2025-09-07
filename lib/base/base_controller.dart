import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../helpers/helper.dart';
import '../network/graph_ql_service.dart';
export '../../../network/graph_ql_service.dart';

class BaseController extends GetxController {
  final GlobalKey<State> _dialogKey = GlobalKey<State>();
  final GraphQLService graphQLService = Get.find();

  void showLoader() {
    if (!(Get.isDialogOpen ?? false)) {
      /*
      Get.dialog(
        // PopScope(
        //   canPop: false, // disables back button
        //   child: Center(
        //     key: _dialogKey,
        //     child: const CircularProgressIndicator(),
        //   ),
        // ),
        WillPopScope(
          onWillPop: () async => false, // disable back button
          child: Center(
            key: _dialogKey,
            child: const CircularProgressIndicator(),
          ),
        ),
        barrierDismissible: false,
      );
      */
    }
  }

  void hideLoader() {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }

  void showSnackBar({required String message}) {
    // Show the snackbar notification
    Get.snackbar(
      '',
      "",
      titleText: Row(
        children: [
          Icon(Icons.check_circle, color: Colors.white),
          SizedBox(width: AppValues.p10),
          Expanded(
            child: Text(
              message,
              style: AppTextStyle.interFont(
                AppValues.f14,
                color: AppColors.whiteColor,
              ),
              maxLines: null, // allow unlimited lines
              softWrap: true, // enable wrapping
            ),
          ),
          Icon(Icons.clear, color: Colors.white),
        ],
      ),
      messageText: SizedBox.shrink(),
      // icon: Icon(Icons.check_circle, color: Colors.white),
      backgroundColor: Colors.black54,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      borderRadius: 10,
      margin: EdgeInsets.all(10),
      duration: Duration(seconds: 2),
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
      forwardAnimationCurve: Curves.easeOutBack,
    );
  }
}

class SharePreferenceConst {
  static const String isLogin = "isLogin";
  static const String access_token = "access_token";
  static const String email = "email";
  static const String name = "name";
  static const String languageCode = "languageCode";
}
