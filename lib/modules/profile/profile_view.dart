import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../helpers/app_common_app_bar.dart';
import 'profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonBackButtonAppBar(title: 'Profile'),
      body: Center(child: Text('Welcome to ProfileView')),
    );
  }
}
