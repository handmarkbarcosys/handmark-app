import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/app_values.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

import '../../../models/address.dart';
import 'address_list_controller.dart';

class AddressListView extends GetView<AddressListController> {
  AddressListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Using a Scaffold with a custom AppBar to mimic the modal behavior
    // return Scaffold(
    //   appBar: AppBar(
    //     backgroundColor: Colors.white,
    //     elevation: 0,
    //     leading: SizedBox(), // Remove default back button
    //     title: const Text(
    //       'Change Address',
    //       style: TextStyle(
    //         color: Colors.black, // AppColors.primaryThemeColor or similar
    //         fontWeight: FontWeight.w500,
    //         fontSize: 18, // AppValues.f18
    //       ),
    //     ),
    //     centerTitle: true,
    //     actions: [
    //       IconButton(
    //         icon: const Icon(Icons.close,
    //             color: Colors.grey), // AppColors.neutralGrey400 or similar
    //         onPressed: () => Get.back(),
    //       ),
    //     ],
    //   ),
    //   body:
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppValues.p16),
            topRight: Radius.circular(AppValues.p16)),
      ),
      padding: const EdgeInsets.symmetric(
          horizontal: AppValues.p19, vertical: AppValues.p20),
      // color: Colors.white,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppValues.p18),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Change Address',
                  style: AppTextStyle.interFont(AppValues.f16,
                      color: AppColors.textPrimaryColor,
                      fontWeight: FontWeight.w600),
                ),
                Spacer(),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: SizedBox(
                      height: AppValues.p24,
                      width: AppValues.p24,
                      child: Center(
                          child: Icon(
                        Icons.clear,
                        color: AppColors.neutralGrey700,
                        // size: AppValues.p12,
                      ))),
                ),
              ],
            ),
          ),

          Expanded(
            child: Obx(
              () => ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: controller.addresses.length,
                itemBuilder: (context, index) {
                  final address = controller.addresses[index];
                  return _buildAddressCard(address,
                      isLast: index == controller.addresses.length - 1);
                },
              ),
            ),
          ),
          const SizedBox(height: 16), // AppValues.p16
          GestureDetector(
            onTap: controller.addNewAddress,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.add,
                      color: Color(
                          0xFF8B6C3F)), // AppColors.primaryThemeColor or similar
                  SizedBox(width: 8),
                  Text(
                    'Add New Address',
                    style: AppTextStyle.interFont(AppValues.f16,
                        color: AppColors.primaryThemeColor,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6), // AppValues.p24
          SizedBox(
            width: double.infinity,
            height: 50, // AppValues.p50
            child: ElevatedButton(
              onPressed: controller.confirmAddressSelection,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(
                    0xFF8B6C3F), // AppColors.primaryThemeColor or similar
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8), // AppValues.p8
                ),
              ),
              child: Text(
                'Continue',
                style: AppTextStyle.interFont(AppValues.f16,
                    color: AppColors.whiteColor, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
    // );
  }

  Widget _buildAddressCard(Address address, {required bool isLast}) {
    return Obx(
      () => Container(
        margin: EdgeInsets.only(bottom: isLast ? 0 : AppValues.p28),
        padding: const EdgeInsets.all(AppValues.p20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppValues.p8),
          border: Border.all(
            color: controller.selectedAddress.value?.id == address.id
                ? AppColors.primaryThemeColor
                : AppColors.hexBDBDBD,
            width: 1.5,
          ),
          // boxShadow: [
          //   BoxShadow(
          //     color: Colors.black
          //         .withOpacity(0.06), // AppColors.hex4B5563.withOpacity(0.06)
          //     blurRadius: 5, // AppValues.p16
          //     offset: const Offset(0, 0), // Offset(0, AppValues.p8)
          //   ),
          // ],
        ),
        child: InkWell(
          onTap: () => controller.selectAddress(address),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(vertical: AppValues.p10),
                      child: Text(
                        address.type,
                        style: AppTextStyle.interFont(AppValues.f16,
                            color: AppColors.hex696969,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(height: 3), // AppValues.p8
                    Text(
                      address.name,
                      style: AppTextStyle.interFont(AppValues.f16,
                          color: AppColors.textPrimaryColor,
                          fontWeight: FontWeight.w600),
                    ),
                    Text(
                      address.fullAddress,
                      style: AppTextStyle.interFont(
                        AppValues.f14,
                        color: AppColors.hex696969,
                      ),
                    ),
                    const SizedBox(height: 6),
                  ],
                ),
              ),
              Obx(
                () => Radio<Address?>(
                  value: address,
                  groupValue: controller.selectedAddress.value,
                  onChanged: (Address? newValue) {
                    if (newValue != null) {
                      controller.selectAddress(newValue);
                    }
                  },
                  activeColor: const Color(0xFF8B6C3F), // Primary color
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
