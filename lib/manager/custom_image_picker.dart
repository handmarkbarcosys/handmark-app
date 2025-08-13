import 'package:flutter/material.dart';
import 'package:handmark_customer_app/helpers/helper.dart';
import 'package:image_picker/image_picker.dart';

class CustomImagePicker extends StatelessWidget {
  const CustomImagePicker({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
        child: Wrap(
          children: <Widget>[
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: Text(
                AppText.takeCamera,
                style: AppTextStyle.interFont(
                  AppValues.p16,
                  color: AppColors.textPrimaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop(ImageSource.camera);
                FocusScope.of(context).unfocus();
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(
                AppText.photoLibrary,
                style: AppTextStyle.interFont(
                  AppValues.p16,
                  color: AppColors.textPrimaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop(ImageSource.gallery);
                FocusScope.of(context).unfocus();
              },
            )
          ],
        ),
      ),
    );
  }
}
