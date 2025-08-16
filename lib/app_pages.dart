import 'package:get/get.dart';
import 'package:handmark_customer_app/modules/cart/addAddress/add_new_address_binding.dart';
import 'package:handmark_customer_app/modules/cart/addAddress/add_new_address_view.dart';
import 'package:handmark_customer_app/modules/cart/addressList/address_list_binding.dart';
import 'package:handmark_customer_app/modules/cart/addressList/address_list_view.dart';
import 'package:handmark_customer_app/modules/cart/couponsList/coupons_list_binding.dart';
import 'package:handmark_customer_app/modules/cart/couponsList/coupons_list_view.dart';
import 'package:handmark_customer_app/modules/cart/myCart/my_cart_binding.dart';
import 'package:handmark_customer_app/modules/cart/myCart/my_cart_view.dart';
import 'package:handmark_customer_app/modules/cart/orderPlaced/order_placed_binding.dart';
import 'package:handmark_customer_app/modules/cart/orderPlaced/order_placed_view.dart';
import 'package:handmark_customer_app/modules/cart/paymentMethod/payment_method_binding.dart';
import 'package:handmark_customer_app/modules/cart/paymentMethod/payment_method_view.dart';
import 'package:handmark_customer_app/modules/orders/orderDetails/order_details_binding.dart';
import 'package:handmark_customer_app/modules/orders/orderDetails/order_details_view.dart';
import 'package:handmark_customer_app/modules/orders/orderList/orders_binding.dart';
import 'package:handmark_customer_app/modules/orders/trackOrder/track_order_binding.dart';
import 'package:handmark_customer_app/modules/orders/trackOrder/track_order_view.dart';
import 'package:handmark_customer_app/modules/product/productDetails/product_details_binding.dart';
import 'package:handmark_customer_app/modules/product/productDetails/product_details_view.dart';
import 'package:handmark_customer_app/modules/product/productSearch/product_search_binding.dart';
import 'package:handmark_customer_app/modules/product/productSearch/product_search_view.dart';
import 'package:handmark_customer_app/modules/mainTab/main_tab_binding.dart';
import 'package:handmark_customer_app/modules/product/reviewsList/reviews_list_binding.dart';
import 'package:handmark_customer_app/modules/product/reviewsList/reviews_list_view.dart';
import 'package:handmark_customer_app/modules/product/writeReview/write_review_binding.dart';
import 'package:handmark_customer_app/modules/product/writeReview/write_review_view.dart';
import 'app_routes.dart';
import 'modules/onboarding/splash/splash_binding.dart';
import 'modules/onboarding/splash/splash_view.dart';
import 'modules/onboarding/tutorial/tutorial_binding.dart';
import 'modules/onboarding/tutorial/tutorial_view.dart';
import 'modules/onboarding/login/login_binding.dart';
import 'modules/onboarding/login/login_view.dart';
import 'modules/onboarding/otp/otp_binding.dart';
import 'modules/onboarding/otp/otp_view.dart';
import 'modules/home/homeView/home_binding.dart';
import 'modules/home/homeView/home_view.dart';
import 'modules/mainTab/main_tab.dart';
import 'modules/home/notifications/notifications_binding.dart';
import 'modules/home/notifications/notifications_view.dart';
import 'modules/orders/orderList/orders_view.dart';

class AppPages {
  static const initial = AppRoutes.mainTab;

  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.tutorial,
      page: () => const TutorialView(),
      binding: TutorialBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.otp,
      page: () => OtpView(),
      binding: OtpBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const MainTabView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.mainTab,
      page: () => const MainTabView(),
      binding: MainTabBinding(),
    ),
    GetPage(
      name: AppRoutes.notifications,
      page: () => const NotificationsView(),
      binding: NotificationsBinding(),
    ),
    GetPage(
      name: AppRoutes.productSearch,
      page: () => ProductSearchView(),
      binding: ProductSearchBinding(),
    ),
    GetPage(
      name: AppRoutes.orders,
      page: () => OrdersView(),
      binding: OrdersBinding(),
    ),
    GetPage(
      name: AppRoutes.orderDetails,
      page: () => OrderDetailsView(),
      binding: OrderDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.trackOrder,
      page: () => TrackOrderView(),
      binding: TrackOrderBinding(),
    ),
    GetPage(
      name: AppRoutes.productDetails,
      page: () => ProductDetailsView(),
      binding: ProductDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.reviewsList,
      page: () => ReviewsListView(),
      binding: ReviewsListBinding(),
    ),
    GetPage(
      name: AppRoutes.writeReview,
      page: () => WriteReviewView(),
      binding: WriteReviewBinding(),
    ),
    GetPage(
      name: AppRoutes.myCart,
      page: () => MyCartView(),
      binding: MyCartBinding(),
    ),
    GetPage(
      name: AppRoutes.addressList,
      page: () => AddressListView(),
      binding: AddressListBinding(),
    ),
    GetPage(
      name: AppRoutes.addAddress,
      page: () => AddNewAddressView(),
      binding: AddNewAddressBinding(),
    ),
    GetPage(
      name: AppRoutes.couponsList,
      page: () => CouponsListView(),
      binding: CouponsListBinding(),
    ),
    GetPage(
      name: AppRoutes.paymentMethod,
      page: () => PaymentMethodView(),
      binding: PaymentMethodBinding(),
    ),
    GetPage(
      name: AppRoutes.orderPlaced,
      page: () => OrderPlacedView(),
      binding: OrderPlacedBinding(),
    ),
  ];
}
