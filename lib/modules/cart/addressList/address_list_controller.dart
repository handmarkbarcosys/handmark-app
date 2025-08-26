import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/app_routes.dart';

import '../../../models/address.dart';
import '../../../base/base_controller.dart';

class AddressListController extends BaseController {
  // Use RxList to store addresses, making it reactive
  var addresses = <Address>[].obs;

  // Rx<Address?> to store the currently selected address, nullable initially
  var selectedAddress = Rx<Address?>(null);

  @override
  void onInit() {
    super.onInit();
    // Simulate fetching initial addresses
    _loadAddresses();
  }

  void _loadAddresses() {
    // Add some dummy addresses for demonstration
    addresses.add(Address(
      id: Address.generateId(),
      type: "Home",
      name: "Nikhil Anand",
      fullAddress: "B-9, Bussiness Park , Road\nNew Ashok Nagar- 110096",
    ));
    addresses.add(Address(
      id: Address.generateId(),
      type: "Office",
      name: "Nikhil Anand",
      fullAddress: "B-9, Bussiness Park , Road\nNew Ashok Nagar- 110096",
    ));

    // Optionally, pre-select the first address if available
    if (addresses.isNotEmpty) {
      selectedAddress.value = addresses.first;
    }
  }

  void selectAddress(Address address) {
    selectedAddress.value = address;
  }

  void addNewAddress() {
    Get.toNamed(AppRoutes.addAddress);
    // // In a real app, you would navigate to an "Add New Address" form
    // Get.snackbar(
    //   "Feature Coming Soon",
    //   "Navigate to Add New Address Form",
    //   snackPosition: SnackPosition.BOTTOM,
    // );
    // // Example: Get.toNamed(AppRoutes.addAddress);
  }

  void confirmAddressSelection() {
    if (selectedAddress.value != null) {
      // You can pass the selected address back to the previous screen
      // or save it globally. For this example, we'll just pop the dialog.
      Get.back(
          result: selectedAddress.value); // Pass result back to calling route
    } else {
      Get.snackbar(
        "No Address Selected",
        "Please select an address or add a new one.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
