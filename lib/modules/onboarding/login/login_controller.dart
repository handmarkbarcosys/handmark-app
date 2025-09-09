import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/user_preferences.dart';

import '../../../app_routes.dart';
import '../../../base/base_controller.dart';

class LoginController extends BaseController {
  var rememberMe = false.obs;
  // TextEditingController mobileNumberController = TextEditingController();
  TextEditingController emmailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  RxBool obscurePassword = true.obs;
  // var mobileError = "".obs;
  var emmailError = "".obs;
  var passwordError = "".obs;

  // final GraphQLService _graphQLService = Get.find();
  var token = "".obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    emmailController.text = 'mohittech8750@gmail.com';
    passwordController.text = 'Mohits@9';
  }

  void toggleObscurePassword() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleRememberMe(bool value) {
    rememberMe.value = value;
  }

  bool validateInputs() {
    // mobileError.value = "";
    emmailError.value = '';
    passwordError.value = "";

    // if (mobileNumberController.text.isEmpty) {
    //   mobileError.value = "Enter mobile number";
    // }
    // else if (mobileNumberController.text.length != 10) {
    //   mobileError.value = "Must be 10 digits";
    // }

    if (emmailController.text.isEmpty) {
      emmailError.value = "Enter mobile number";
    } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
        .hasMatch(emmailController.text)) {
      emmailError.value = "Enter valid email address";
    }

    if (passwordController.text.isEmpty) {
      passwordError.value = "Enter password";
    }
    // else if (passwordController.text.length < 6) {
    //   passwordError.value = "Min 6 characters";
    // }

    // return mobileError.value.isEmpty && passwordError.value.isEmpty;
    return emmailError.value.isEmpty && passwordError.value.isEmpty;
  }

  Future<void> login() async {
    Get.focusScope?.unfocus();
    if (!validateInputs()) return;
    UserPreferences.setToken("ajay 123");
    Get.offNamed(AppRoutes.mainTab);
    return;
    showLoader();

    const String loginMutation = r'''
      mutation generateCustomerToken($email: String!, $password: String!) {
        generateCustomerToken(email: $email, password: $password) {
          token
        }
      }
    ''';

    final result = await graphQLService.mutate(
      loginMutation,
      variables: {
        "email":
            emmailController.text.trim(), // using mobile as email placeholder
        "password": passwordController.text.trim(),
      },
    );

    String reponseToken = result.data?['generateCustomerToken']['token'];
    print("Token: ${reponseToken}");

    if (reponseToken.isNotEmpty) {
      token.value = reponseToken;
      UserPreferences.setToken(reponseToken);
      await Get.putAsync<GraphQLService>(
          () async => await GraphQLService().init(token: reponseToken));
      Get.offNamed(AppRoutes.mainTab);
    } else if (result.hasException) {
      print("Error: ${result.exception}");
      showSnackBar(message: result.exception.toString());
    } else {
      showSnackBar(message: "Soething wen't wrong, Please try after somemtime");
    }
    hideLoader();
  }

  void continueToLogin() {
    login();
    // Get.toNamed(AppRoutes.otp);
  }
}
