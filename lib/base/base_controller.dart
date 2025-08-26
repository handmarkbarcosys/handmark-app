import 'package:flutter/material.dart';
import 'package:get/get.dart';
export '../../../network/graph_ql_service.dart';

class BaseController extends GetxController {
  final GlobalKey<State> _dialogKey = GlobalKey<State>();

  void showLoader() {
    if (!(Get.isDialogOpen ?? false)) {
      Get.dialog(
        PopScope(
          canPop: false, // disables back button
          child: Center(
            key: _dialogKey,
            child: const CircularProgressIndicator(),
          ),
        ),
        // WillPopScope(
        //   onWillPop: () async => false, // disable back button
        //   child: Center(
        //     key: _dialogKey,
        //     child: const CircularProgressIndicator(),
        //   ),
        // ),
        barrierDismissible: false,
      );
    }
  }

  void hideLoader() {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }
}
