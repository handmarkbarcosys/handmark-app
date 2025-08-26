import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/modules/cart/addAddress/view/address_added_successfully.dart';

import '../../../models/address.dart';
import '../../../base/base_controller.dart';

class AddNewAddressController extends BaseController {
  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final flatStreetController = TextEditingController();
  final landmarkController = TextEditingController();
  final stateController = TextEditingController();
  final cityDistrictController = TextEditingController();
  final pincodeController = TextEditingController();

  // Reactive variables for radio buttons
  var addressType = 'Home'.obs; // 'Home' or 'Office'
  var isDefaultAddress = false.obs;

  @override
  void onClose() {
    // Dispose all controllers when the GetX controller is closed
    nameController.dispose();
    mobileController.dispose();
    flatStreetController.dispose();
    landmarkController.dispose();
    stateController.dispose();
    cityDistrictController.dispose();
    pincodeController.dispose();
    super.onClose();
  }

  void setAddressType(String type) {
    addressType.value = type;
  }

  void toggleDefaultAddress(bool? value) {
    if (value != null) {
      isDefaultAddress.value = value;
    }
  }

  void saveAddress() async {
    final selectedAddress = await Get.bottomSheet(
      AddressAddedSuccessfully(),
    );

    // showModalBottomSheet(
    //     context: Get.context!,
    //     // isScrollControlled: true,
    //     shape: const RoundedRectangleBorder(
    //       borderRadius: BorderRadius.vertical(
    //         top: Radius.circular(20), // Adjust the radius as needed
    //       ),
    //     ),
    //     builder: (context) => AddressAddedSuccessfully(
    //           onContinue: () {
    //             Get.back(); // Go back after saving
    //           },
    //         ));
    return;

    // Basic validation
    if (nameController.text.isEmpty ||
        mobileController.text.isEmpty ||
        flatStreetController.text.isEmpty ||
        pincodeController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please fill in all required fields (Name, Mobile, Flat/Street, Pincode)",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // Construct the full address string
    final fullAddress = "${flatStreetController.text}, "
        "${landmarkController.text.isNotEmpty ? "${landmarkController.text}, " : ""}"
        "${cityDistrictController.text}, "
        "${stateController.text} - ${pincodeController.text}";

    // Create a new Address object
    final newAddress = Address(
      id: Address.generateId(), // Generate a unique ID
      type: addressType.value,
      name: nameController.text,
      fullAddress: fullAddress,
    );

    // In a real app, you would typically:
    // 1. Send this address to your backend/API.
    // 2. Add it to a list of addresses (e.g., in AddressController if it manages a global list).

    // For now, let's just show a success message and print the address
    Get.snackbar(
      "Success!",
      "Address Added: ${newAddress.type} - ${newAddress.name}",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
    print(
        "New Address Saved: ${newAddress.toJson()}"); // Assuming toJson() exists on Address
    // If you need to pass this back to the previous screen (e.g., AddressView), use Get.back(result: newAddress);
    Get.back(); // Go back after saving
  }
}
