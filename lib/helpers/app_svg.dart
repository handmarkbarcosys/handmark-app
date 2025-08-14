import 'dart:ui';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

class AppSvg {
  static SvgPicture splashLogo =
      SvgPicture.asset(AppAssets.splashIcon, height: 165, width: 167);

  static SvgPicture welcomeLogo =
      SvgPicture.asset(AppAssets.welcomeLogo, height: 92, width: 119);

  static SvgPicture loginLogo =
      SvgPicture.asset(AppAssets.welcomeLogo, height: 53.5, width: 69);

  static SvgPicture sellerLoginIcon =
      SvgPicture.asset(AppAssets.sellerLoginIcon, height: 22, width: 17);

  static SvgPicture sellerRegistrationIcon =
      SvgPicture.asset(AppAssets.sellerRegistrationIcon, height: 22, width: 22);

  static SvgPicture loginEmailIcon =
      SvgPicture.asset(AppAssets.loginEmailIcon, height: 12, width: 17);

  static SvgPicture homeCart =
      SvgPicture.asset(AppAssets.homeCart, height: 30, width: 30);

  static SvgPicture homeMenu =
      SvgPicture.asset(AppAssets.homeMenu, height: 11, width: 18);

  static SvgPicture homeScreenLogo =
      SvgPicture.asset(AppAssets.homeScreenLogo, height: 18.6, width: 110);

  static SvgPicture homeSearchSort =
      SvgPicture.asset(AppAssets.homeSearchSort, height: 15.5, width: 15.5);

  static SvgPicture homeSearch =
      SvgPicture.asset(AppAssets.homeSearch, height: 16, width: 16);

  static SvgPicture homeNotification =
      SvgPicture.asset(AppAssets.homeNotification, height: 18, width: 18);

  static SvgPicture productRatingIcon =
      SvgPicture.asset(AppAssets.productRatingIcon, height: 16, width: 16);

  static SvgPicture tabCategories =
      SvgPicture.asset(AppAssets.tabCategories, height: 22, width: 22);

  static SvgPicture tabHome =
      SvgPicture.asset(AppAssets.tabHome, height: 22, width: 22);

  static SvgPicture tabOrder =
      SvgPicture.asset(AppAssets.tabOrder, height: 22, width: 22);

  static SvgPicture tabProfile =
      SvgPicture.asset(AppAssets.tabProfile, height: 23, width: 22);

  static SvgPicture tabWhatApp =
      SvgPicture.asset(AppAssets.tabWhatApp, height: 22, width: 22);

  static SvgPicture cartIcon =
      SvgPicture.asset(AppAssets.cartIcon, height: 28, width: 28);

  static SvgPicture filterProduct =
      SvgPicture.asset(AppAssets.filterProduct, height: 24, width: 24);

  static SvgPicture sortProduct =
      SvgPicture.asset(AppAssets.sortProduct, height: 24, width: 24);

//Side Menu
  static SvgPicture sideMenuAccount =
      SvgPicture.asset(AppAssets.sideMenuAccount, height: 25, width: 25);
  static SvgPicture sideMenuOrder =
      SvgPicture.asset(AppAssets.sideMenuOrder, height: 25, width: 25);
  static SvgPicture sideMenuPassword =
      SvgPicture.asset(AppAssets.sideMenuPassword, height: 25, width: 25);
  static SvgPicture sideMenuSetting =
      SvgPicture.asset(AppAssets.sideMenuSetting, height: 25, width: 25);
  static SvgPicture sideMenuWallet =
      SvgPicture.asset(AppAssets.sideMenuWallet, height: 25, width: 25);
  static SvgPicture sideMenuWishlist =
      SvgPicture.asset(AppAssets.sideMenuWishlist, height: 25, width: 25);
  static SvgPicture sideMenuLogOut =
      SvgPicture.asset(AppAssets.sideMenuLogOut, height: 25, width: 25);

  //Notifications
  static SvgPicture noNotifications =
      SvgPicture.asset(AppAssets.noNotifications, height: 100, width: 100);
  static SvgPicture notificationFlashSaleAlert = SvgPicture.asset(
      AppAssets.notificationFlashSaleAlert,
      height: 25,
      width: 25);
  static SvgPicture notificationOrderShipped = SvgPicture.asset(
      AppAssets.notificationOrderShipped,
      height: 18,
      width: 22);
  static SvgPicture notificationProductReview = SvgPicture.asset(
      AppAssets.notificationProductReview,
      height: 21,
      width: 24);
  static SvgPicture notificationUpi =
      SvgPicture.asset(AppAssets.notificationUpi, height: 19.3, width: 25);

  static SvgPicture orderFilter =
      SvgPicture.asset(AppAssets.orderFilter, height: 12, width: 12);

  static SvgPicture orderHelp =
      SvgPicture.asset(AppAssets.orderHelp, height: 14, width: 14);

  static SvgPicture ratingStarUnfill =
      SvgPicture.asset(AppAssets.ratingStarUnfill, height: 16, width: 16);

  static SvgPicture orderStatusDelivered =
      SvgPicture.asset(AppAssets.orderStatusDelivered, height: 22, width: 23);

  static SvgPicture orderStatusInProgress =
      SvgPicture.asset(AppAssets.orderStatusInProgress, height: 22, width: 22);

  static SvgPicture orderStatusPlaced =
      SvgPicture.asset(AppAssets.orderStatusPlaced, height: 22, width: 22);

  static SvgPicture orderStatusShipped =
      SvgPicture.asset(AppAssets.orderStatusShipped, height: 22, width: 17);

//Product Details
  static SvgPicture productDetailCodAvailable = SvgPicture.asset(
      AppAssets.productDetailCodAvailable,
      height: 14,
      width: 20);

  static SvgPicture productDetailExchangeReturn = SvgPicture.asset(
      AppAssets.productDetailExchangeReturn,
      height: 16,
      width: 16);

  static SvgPicture productDetailGetItBuy = SvgPicture.asset(
      AppAssets.productDetailGetItBuy,
      height: 16.52,
      width: 15);

  static SvgPicture productDetailAddToCart = SvgPicture.asset(
      AppAssets.productDetailAddToCart,
      height: 18.75,
      width: 18.31);

  static SvgPicture productDetailShareIcon =
      SvgPicture.asset(AppAssets.productDetailShareIcon, height: 24, width: 24);

  static SvgPicture productDetailUnlikeIcon = SvgPicture.asset(
      AppAssets.productDetailUnlikeIcon,
      height: 24,
      width: 24);

  static SvgPicture productDetailCartIcon = SvgPicture.asset(
      AppAssets.productDetailCartIcon,
      height: 16.35,
      width: 16.71);

  static SvgPicture productDetailBackArrow =
      SvgPicture.asset(AppAssets.productDetailBackArrow, height: 24, width: 24);

  static SvgPicture addReview =
      SvgPicture.asset(AppAssets.addReview, height: 12, width: 12);

  static SvgPicture reviewDateTiem =
      SvgPicture.asset(AppAssets.reviewDateTiem, height: 15, width: 15);

  static SvgPicture writeReviewEmmptyStar =
      SvgPicture.asset(AppAssets.writeReviewEmmptyStar, height: 20, width: 20);

  static SvgPicture writeReviewEmmptyStarWithColor(Color color) =>
      SvgPicture.asset(
        AppAssets.writeReviewEmmptyStar,
        height: 20,
        width: 20,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      );

  static SvgPicture writeReviewFilledStar =
      SvgPicture.asset(AppAssets.writeReviewFilledStar, height: 20, width: 20);

  //Cart
  static SvgPicture cartMminus =
      SvgPicture.asset(AppAssets.cartMminus, height: 1, width: 10);

  static SvgPicture cartPlus =
      SvgPicture.asset(AppAssets.cartPlus, height: 10, width: 10);

  static SvgPicture cartReomveProduct =
      SvgPicture.asset(AppAssets.cartReomveProduct, height: 17, width: 17);

  static SvgPicture cartSizeDropDown =
      SvgPicture.asset(AppAssets.cartSizeDropDown, height: 5, width: 9);
}
