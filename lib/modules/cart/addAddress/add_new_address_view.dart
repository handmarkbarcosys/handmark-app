import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/app_text_style.dart';

import '../../../helpers/helper.dart';
import 'add_new_address_controller.dart';

class AddNewAddressView extends GetView<AddNewAddressController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonBackButtonAppBar(title: 'Add New Address'),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
            horizontal: AppValues.p24, vertical: AppValues.p8),
        child: Column(
          children: [
            _buildTextField(
              textController: controller.nameController,
              placeholder: 'Name',
            ),
            _buildTextField(
              textController: controller.mobileController,
              placeholder: 'Mobile Number',
              keyboardType: TextInputType.phone,
            ),
            _buildTextField(
              textController: controller.flatStreetController,
              placeholder: 'Flat No. Street Details',
              // isMultiLine: true,
            ),
            _buildTextField(
              textController: controller.landmarkController,
              placeholder: 'Landmark',
            ),
            _buildTextField(
              textController: controller.stateController,
              placeholder: 'State',
            ),
            _buildTextField(
              textController: controller.cityDistrictController,
              placeholder: 'City/District',
            ),
            _buildTextField(
              textController: controller.pincodeController,
              placeholder: 'Pincode',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppValues.p10),
            Row(
              children: [
                const Text(
                  'Address Type',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    fontSize: 16, // AppValues.f16
                    fontWeight: FontWeight.w600,
                    color: Colors.black, // AppColors.text
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppValues.p15),
            Obx(
              () => Row(
                children: [
                  Radio<String>(
                    value: 'Home',
                    groupValue: controller.addressType.value,
                    onChanged: (value) => controller.setAddressType(value!),
                    activeColor:
                        const Color(0xFF8B6C3F), // AppColors.primaryThemeColor
                  ),
                  Text(
                    'Home',
                    style: AppTextStyle.interFont(
                      AppValues.f16,
                      color: AppColors.textPrimaryColor,
                    ),
                  ),
                  const SizedBox(width: 16), // AppValues.p16
                  Radio<String>(
                    value: 'Office',
                    groupValue: controller.addressType.value,
                    onChanged: (value) => controller.setAddressType(value!),
                    activeColor:
                        const Color(0xFF8B6C3F), // AppColors.primaryThemeColor
                  ),
                  Text(
                    'Office',
                    style: AppTextStyle.interFont(
                      AppValues.f16,
                      color: AppColors.textPrimaryColor,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(vertical: AppValues.p20),
              color: AppColors.hexBDBDBD,
              height: 0.5,
            ),
            Obx(
              () => CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Use as default address',
                  style: AppTextStyle.interFont(
                    AppValues.f16,
                    color: AppColors.textPrimaryColor,
                  ),
                ),
                value: controller.isDefaultAddress.value,
                onChanged: controller.toggleDefaultAddress,
                activeColor:
                    const Color(0xFF8B6C3F), // AppColors.primaryThemeColor
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ),
            const SizedBox(height: AppValues.p30),
            SizedBox(
              width: double.infinity,
              height: AppValues.p48,
              child: ElevatedButton(
                onPressed: controller.saveAddress,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryThemeColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppValues.p8),
                  ),
                ),
                child: Text(
                  'Continue',
                  style: AppTextStyle.interFont(
                    AppValues.f16,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
      {required TextEditingController textController,
      required String placeholder,
      TextInputType keyboardType = TextInputType.text,
      bool isMultiLine = false}) {
    return Container(
      height: isMultiLine ? AppValues.p90 : AppValues.p60,
      margin: EdgeInsets.symmetric(vertical: AppValues.p8),
      padding: EdgeInsets.symmetric(horizontal: AppValues.p24, vertical: 0),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.hexBDBDBD),
        borderRadius: BorderRadius.circular(AppValues.p5),
      ),
      child: Center(
        child: TextField(
          controller: textController,
          style: AppTextStyle.interFont(AppValues.p16,
              color: AppColors.text, fontWeight: FontWeight.w600),
          keyboardType: keyboardType,
          // textAlignVertical: TextAlignVertical
          //     .center, // This property helps with vertical alignment
          decoration: InputDecoration(
            labelText: placeholder,
            labelStyle: AppTextStyle.interFont(AppValues.p14,
                color: AppColors.hex696969),
            floatingLabelStyle: AppTextStyle.interFont(AppValues.p12,
                color: AppColors.hex696969),
            // floatingLabelStyle: TextStyle(
            //   color: AppColors.hex696969,
            //   fontSize: 12,
            //   height: 1.5, // creates space between label and text
            // ),
            floatingLabelBehavior: FloatingLabelBehavior.auto,
            border: InputBorder.none, // removes all borders
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 5),
          ),
        ),
      ),
    );
    // const SizedBox(height: AppValues.p14),
  }

  Widget _buildAddressAddedSuccessfully() {
    return Column(
      children: [
        SizedBox(
          height: AppValues.p60,
        ),
        Center(
          child: Image.asset(AppAssets.addressAddedSuccessfully),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: AppValues.p27),
          child: Text(
            'Address Added\nsuccesfully !',
            style: AppTextStyle.interFont(
              AppValues.f24,
              color: AppColors.textPrimaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(
          width: double.infinity,
          height: AppValues.p48,
          child: ElevatedButton(
            onPressed: controller.saveAddress,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryThemeColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppValues.p8),
              ),
            ),
            child: Text(
              'Continue',
              style: AppTextStyle.interFont(
                AppValues.f16,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        SizedBox(
          height: AppValues.p20,
        ),
      ],
    );
  }
}
