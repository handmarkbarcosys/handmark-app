import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/modules/product/writeReview/view/star_rating.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../../../helpers/helper.dart';
import '../../../manager/custom_image_picker.dart';
import 'write_review_controller.dart';
import 'package:path/path.dart';

class WriteReviewView extends GetView<WriteReviewController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonBackButtonAppBar(title: 'Write Review'),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
        child: Column(
          children: [
            //Product Info
            Padding(
              padding: EdgeInsets.symmetric(vertical: AppValues.p31),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: AppValues.p84,
                    height: AppValues.p108,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        AppAssets.manCategory,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppValues.p14),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Men Block Print Regular Fit Shirt with Patch Pocket',
                          style: AppTextStyle.interFont(
                            AppValues.f14,
                            color: AppColors.primaryThemeColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: AppValues.p11),
                        Row(
                          children: [
                            Text(
                              '₹2,699.00',
                              style: AppTextStyle.interFont(
                                AppValues.f14,
                                color: AppColors.text,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: AppValues.p7),
                            Text(
                              '₹40.25',
                              style: AppTextStyle.interFont(
                                AppValues.f10,
                                color: AppColors.neutralGrey400,
                                fontWeight: FontWeight.w500,
                              ).copyWith(
                                  decoration: TextDecoration.lineThrough),
                            ),
                            const SizedBox(width: AppValues.p5),
                            Text(
                              '15% OFF',
                              style: AppTextStyle.interFont(
                                AppValues.f10,
                                color: AppColors.primaryThemeColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppValues.p12),
                        SvgStarRating(
                          onRatingChanged: (value) {},
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Container(
              height: AppValues.p60,
              padding: EdgeInsets.symmetric(horizontal: AppValues.p20),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.hexBDBDBD),
                borderRadius: BorderRadius.circular(AppValues.p5),
              ),
              child: TextField(
                style: AppTextStyle.interFont(AppValues.p16,
                    color: AppColors.text, fontWeight: FontWeight.w600),
                decoration: InputDecoration(
                  labelText: 'Heading of your review',
                  labelStyle: AppTextStyle.interFont(AppValues.p14,
                      color: AppColors.hex696969, fontWeight: FontWeight.w500),
                  floatingLabelStyle: TextStyle(
                    color: AppColors.hex696969,
                    fontSize: 12,
                    height: 1.5, // creates space between label and text
                  ),
                  floatingLabelBehavior: FloatingLabelBehavior.auto,
                  border: InputBorder.none, // removes all borders
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: AppValues.p14),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                maxLines: 5,
                style: AppTextStyle.interFont(AppValues.p14,
                    color: AppColors.text, fontWeight: FontWeight.w500),
                decoration: InputDecoration(
                  labelStyle: AppTextStyle.interFont(AppValues.p14,
                      color: AppColors.hex696969, fontWeight: FontWeight.w500),
                  border: InputBorder.none,
                  hintText: "Write Your Review",
                  hintStyle: TextStyle(color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: AppValues.p14),
            // Add photo
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Add Photo",
                  style: AppTextStyle.interFont(AppValues.p14,
                      color: AppColors.hex696969, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: AppValues.p11),
                Container(
                  height: AppValues.p64,
                  child: Obx(() {
                    final itemCount = controller.images.length < 5
                        ? controller.images.length + 1
                        : controller.images.length;

                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: itemCount,
                      itemBuilder: (context, index) {
                        if (index == controller.images.length &&
                            controller.images.length < 5) {
                          // Add button
                          return Padding(
                            padding: const EdgeInsets.only(
                                right: 10), // AppValues.p10
                            child: GestureDetector(
                              onTap: () {
                                showImagePicker(context);
                              },
                              child: Container(
                                height: 64,
                                width: 64,
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(color: Colors.grey.shade400),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Icon(
                                    Icons.add_photo_alternate_outlined,
                                    color: Colors.grey),
                              ),
                            ),
                          );
                        } else {
                          // Image preview with delete
                          return Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image.file(
                                    File(controller.images[index].path),
                                    height: 64,
                                    width: 64,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  right: -8,
                                  top: -8,
                                  child: IconButton(
                                    icon: Icon(Icons.close,
                                        color: Colors.red, size: 18),
                                    onPressed: () =>
                                        controller.removeImage(index),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                      },
                    );
                  }),
                ),
              ],
            ),
            const SizedBox(height: AppValues.p48),

            // Submit Review
            Obx(
              () => SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: controller.isValidFields.value
                        ? AppColors.primaryThemeColor
                        : AppColors.hexF3F4F6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppValues.r10),
                    ),
                    elevation: 0,
                  ),
                  onPressed: controller.isValidFields.value
                      ? controller.submitReview
                      : null,
                  child: Text(
                    'Submit Review',
                    style: AppTextStyle.interFont(
                      AppValues.p16,
                      color: controller.isValidFields.value
                          ? Colors.white
                          : AppColors.hex696969,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppValues.p20),
          ],
        ),
      ),
    );
  }

  void showImagePicker(BuildContext context) async {
    ImageSource? result = await showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return const CustomImagePicker();
      },
    );
    if (result != null) {
      try {
        List<XFile>? pickedImages;
        if (result == ImageSource.camera) {
          // Open the camera and capture a single image
          XFile? image = await ImagePicker().pickImage(
            source: ImageSource.camera,
            maxHeight: 500.ss,
            maxWidth: 500.ss,
          );
          if (image != null) {
            pickedImages = [image];
          }
        } else if (result == ImageSource.gallery) {
          // Pick multiple images from the gallery
          pickedImages = await ImagePicker().pickMultiImage(
            limit: 5,
            maxHeight: 500.ss,
            maxWidth: 500.ss,
          );
        }
        if (pickedImages!.isNotEmpty) {
          controller.images.assignAll(pickedImages ?? []);
          // for (XFile entity in pickedImages) {
          //   File file = File(entity.path);
          //   if (await file.exists()) {
          //     String imagePath = file.path;

          //     var appDocumentsDir = Platform.isAndroid
          //         ? await getExternalStorageDirectory()
          //         : await getApplicationDocumentsDirectory();

          //     if (appDocumentsDir != null) {
          //       final newFilePath =
          //           '${appDocumentsDir.path}/${basename(file.path)}';
          //       final newFile = await file.copy(newFilePath);
          //       imagePath = newFile.path;
          //     } else {
          //       throw Exception(
          //           "Could not determine application storage directory.");
          //     }
          //   }
          // }
        }
      } catch (e) {
        debugPrint(e.toString());
      }
    }
    // if (field.isRequired && field.selectedImages.isEmpty) {
    //   // Update the form validation state
    //   controller.isClickOnSubmit.value = false;
    //   field.showValidation.value =
    //       true; // If no images are selected, trigger validation
    // } else {
    //   controller.isClickOnSubmit.value = true;
    //   field.showValidation.value = false;
    // }
  }
}
