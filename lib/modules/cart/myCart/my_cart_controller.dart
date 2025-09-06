import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/app_routes.dart';
import 'package:handmark_customer_app/models/address.dart';
import 'package:handmark_customer_app/models/cart_product.dart';
import 'package:handmark_customer_app/modules/cart/addressList/address_list_controller.dart';

import '../../../helpers/helper.dart';
import '../../../models/coupon.dart';
import '../addressList/address_list_view.dart';
import '../../../base/base_controller.dart';

class MyCartController extends BaseController {
  final RxBool isLoading = false.obs;
  var cartItems = <CartProduct>[].obs;
  var appliedCoupon = Rx<Coupon?>(null);

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  void loadCart() {
    isLoading.value = true;

    Future.delayed(Duration(milliseconds: 2000), () {
      cartItems.assignAll([
        CartProduct(
            id: '1',
            name: 'Men Block Print Regular Fit Shirt with Patch Pocket',
            imageUrl: '',
            price: 2699,
            originalPrice: 3699,
            size: 'L'),
        CartProduct(
            id: '22',
            name: 'Men Block Print Regular Fit Shirt with Patch Pocket',
            imageUrl: '',
            price: 1699,
            originalPrice: 2699,
            size: 'XL'),
        CartProduct(
            id: '3',
            name: 'Men Block Print Regular Fit Shirt with Patch Pocket',
            imageUrl: '',
            price: 699,
            originalPrice: 1699,
            size: 'M'),
      ]);
      isLoading.value = false;
    });
  }

  // Add a product to the cart
  void addToCart(CartProduct product) {
    // Check if the product already exists in the cart
    var existingProduct = cartItems.firstWhereOrNull(
      (item) => item.id == product.id && item.size == product.size,
    );

    if (existingProduct != null) {
      // If the product exists, just increase the quantity
      existingProduct.quantity.value++;
    } else {
      // Otherwise, add the new product to the cart
      cartItems.add(product);
    }
  }

  // Increase the quantity of a product
  void increaseQuantity(CartProduct product) {
    product.quantity.value++;
  }

  // Decrease the quantity of a product
  void decreaseQuantity(CartProduct product) {
    if (product.quantity.value > 1) {
      product.quantity.value--;
    } else {
      // If quantity is 1, remove the product
      showRemoveProductDialog(product);
    }
  }

  // Remove a product from the cart
  void removeFromCart(CartProduct product) {
    cartItems.removeWhere(
        (item) => item.id == product.id && item.size == product.size);

    // Show the snackbar notification
    showSnackBar(message: 'Item Removed from cart');
  }

  // void showSnackBar({required String message}) {
  //   // Show the snackbar notification
  //   Get.snackbar(
  //     '',
  //     "",
  //     titleText: Row(
  //       children: [
  //         Icon(Icons.check_circle, color: Colors.white),
  //         SizedBox(
  //           width: AppValues.p10,
  //         ),
  //         Text(
  //           message,
  //           style: AppTextStyle.interFont(AppValues.f14,
  //               color: AppColors.whiteColor),
  //         ),
  //         Spacer(),
  //         Icon(Icons.clear, color: Colors.white),
  //       ],
  //     ),
  //     messageText: SizedBox.shrink(),
  //     // icon: Icon(Icons.check_circle, color: Colors.white),
  //     backgroundColor: Colors.black54,
  //     colorText: Colors.white,
  //     snackPosition: SnackPosition.BOTTOM,
  //     borderRadius: 10,
  //     margin: EdgeInsets.all(10),
  //     duration: Duration(seconds: 2),
  //     isDismissible: true,
  //     dismissDirection: DismissDirection.horizontal,
  //     forwardAnimationCurve: Curves.easeOutBack,
  //   );
  // }

// inside your CartController class

  void showRemoveProductDialog(CartProduct product) {
    Get.dialog(
      CupertinoAlertDialog(
        title: const Text("Remove from Cart?"),
        content: const Text("Are you sure you want to remove this item?"),
        actions: <CupertinoDialogAction>[
          CupertinoDialogAction(
            child: const Text("Cancel"),
            onPressed: () {
              Get.back(); // Close the dialog
            },
          ),
          CupertinoDialogAction(
            child: const Text("Remove"),
            isDestructiveAction: true, // This will make the text red
            onPressed: () {
              Get.back(); // Close the dialog
              removeFromCart(product);
            },
          ),
        ],
      ),
    );
  }

  // Calculate the total price of all items in the cart
  double get totalPrice => cartItems.fold(
      0, (sum, item) => sum + (item.price * item.quantity.value));

  double get discount => appliedCoupon.value != null ? 50 : 0;
  double get deliveryCharges => 30;

  double get totalAmountAfterDiscount =>
      (totalPrice - discount) + deliveryCharges;

  void exploreProducts() {
    // Navigate to categories screen
    Get.back(); // Go back to previous screen
  }

  void chooseAddressList() async {
    // Put the controller before showing the bottom sheet
    final addressController = Get.put(AddressListController());

    final selectedAddress = await Get.bottomSheet(
      AddressListView(),
      // isScrollControlled: true, // Optional: for full height bottom sheet
    );

    // After the bottom sheet is dismissed, remove the controller from memory
    Get.delete<AddressListController>();

    // Use Get.to() to present the view as a modal
    // final selectedAddress = await Get.to(
    //   () => const AddressListView(),
    //   binding: AddressListBinding(), // Pass the binding here
    //   fullscreenDialog: false, // This makes it a modal dialog
    // );

    // If an address was selected and returned, update your cart controller
    if (selectedAddress != null && selectedAddress is Address) {
      Get.snackbar(
        "Address Selected",
        "Selected: ${selectedAddress.type} - ${selectedAddress.name}",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      // Assuming cartController has a way to update the delivery address
      // For example: controller.updateDeliveryAddress(selectedAddress);
    }
  }

  void openCouponList() async {
    final selectedCoupon = await Get.toNamed(AppRoutes.couponsList);
    if (selectedCoupon != null && selectedCoupon is Coupon) {
      applyCoupon(selectedCoupon);

      showSnackBar(message: 'Yay, You saved ₹$discount in this order');
    }
  }

  // Method to apply a coupon
  void applyCoupon(Coupon coupon) {
    appliedCoupon.value = coupon;
    // You might also want to update your price details here
    // For example: calculatePriceWithCoupon();
  }

  // Method to remove a coupon
  void removeCoupon() {
    appliedCoupon.value = null;
    // Recalculate prices
    // For example: calculatePrice();
  }

  void continueToPaymentTapped() {
    Get.toNamed(AppRoutes.paymentMethod, arguments: totalAmountAfterDiscount);
  }
}
