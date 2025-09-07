import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/app_routes.dart';
import 'package:handmark_customer_app/modules/home/homeView/sections/home_trending.dart';
import 'package:handmark_customer_app/modules/product/productDetails/view/product_rating_view.dart';
import '../../../helpers/helper.dart';
import 'product_details_controller.dart';

class ProductDetailsView extends GetView<ProductDetailsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        toolbarHeight: AppValues.p50,
        backgroundColor: Colors.transparent,
        elevation: 0,
        // left button
        leadingWidth: AppValues.p36 + AppValues.p24,
        leading: Padding(
          padding:
              const EdgeInsets.only(left: AppValues.p24), // centers vertically
          child: GestureDetector(
            child: Center(
              child: Container(
                height: AppValues.p36,
                width: AppValues.p36,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppAssets.productDetailTopNavBgImage),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Center(child: AppSvg.productDetailBackArrow),
              ),
            ),
            onTap: () => Get.back(),
          ),
        ),
        // leading: IconButton(
        //   padding: EdgeInsets.only(left: AppValues.p20),
        //   iconSize: AppValues.f36,
        //   icon: Image.asset(AppAssets.backArrow),
        //   onPressed: () => Get.back(),
        // ),
        // three right buttons
        actions: [
          _buildNavAction(
            AppSvg.productDetailUnlikeIcon,
            didTap: () {},
          ),
          const SizedBox(width: AppValues.p10),
          _buildNavAction(
            AppSvg.productDetailShareIcon,
            didTap: () {},
          ),
          const SizedBox(width: AppValues.p10),
          _buildNavAction(
            AppSvg.productDetailCartIcon,
            didTap: () {
              Get.toNamed(AppRoutes.myCart);
            },
          ),
          const SizedBox(width: AppValues.p24),
        ],
      ),
      body: controller.product == null
          ? Center(child: SizedBox())
          : SingleChildScrollView(
              child: Column(
                children: [
                  _buildProductImagesWidget(context),
                  // const SizedBox(height: AppValues.p5),
                  _buildEnterDeliveryPinCode(),
                  const SizedBox(height: AppValues.p5),
                  _buildDeliverAddressCard(),
                  const SizedBox(height: AppValues.p5),
                  _buildProductDetailsCard(),
                  const SizedBox(height: AppValues.p5),
                  _buildRatingReviewsCard(),
                  const SizedBox(height: AppValues.p5),
                  HomeTrending(sectionTitle: "Recent Product"),
                  SizedBox(
                    height: AppValues.p20,
                  )
                ],
              ),
            ),
      bottomNavigationBar: controller.product == null
          ? null
          : SafeArea(
              child: Container(
                padding: EdgeInsets.symmetric(
                    horizontal: AppValues.p24, vertical: AppValues.p10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, -4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: controller.didTapAddToCart,
                        icon: AppSvg.productDetailAddToCart,
                        label: Text(
                          'Add to cart',
                          style: AppTextStyle.interFont(
                            AppValues.f14,
                            color: AppColors.primaryThemeColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: AppColors.primaryThemeColor),
                          padding: const EdgeInsets.symmetric(
                              vertical: 15), // ✅ vertical padding
                          minimumSize:
                              const Size.fromHeight(48), // ✅ height = 48
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppValues.p31),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: controller.didTapBuyNow,
                        child: Text(
                          'Buy Now',
                          style: AppTextStyle.interFont(
                            AppValues.f14,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryThemeColor,
                          padding: const EdgeInsets.symmetric(
                              vertical: 15), // ✅ vertical padding
                          minimumSize:
                              const Size.fromHeight(48), // ✅ height = 48
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildNavAction(Widget icon, {required VoidCallback didTap}) {
    return Center(
      child: GestureDetector(
        onTap: didTap,
        child: Container(
          // margin: const EdgeInsets.symmetric(vertical: 8), // centers vertically
          height: AppValues.p36,
          width: AppValues.p36,
          decoration: BoxDecoration(
            // color: Colors.red,
            image: DecorationImage(
              image: AssetImage(AppAssets.productDetailTopNavBgImage),
              fit: BoxFit.cover,
            ),
          ),
          child: Center(child: icon),
        ),
      ),
    );
  }

  static double getProductImageWidth(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return ((size.width - ((AppValues.p24 * 2) + (AppValues.p12 * 3) + 1)) / 4);
  }

  Widget _buildProductImagesWidget(BuildContext context) {
    final price =
        controller.product?.priceRange.minimumPrice?.regularPrice?.value ?? 0.0;

    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1.1,
          // child: Image.asset(
          //   AppAssets.productDetailsImage,
          //   fit: BoxFit.cover,
          // ),
          child: AppCacheImage(
            imageUrl: controller.product?.image?.url ?? "",
          ),
        ),

        // Thumbnail images
        Padding(
          padding: const EdgeInsets.symmetric(
              vertical: AppValues.p11, horizontal: AppValues.p24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: getProductImageWidth(context),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemCount: 7, //productImages.length, // ✅ dynamic list
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        right: AppValues.p12,
                        // left: index == 0
                        //     ? AppValues.p16
                        //     : 0, // extra left padding on first
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(AppValues.p10),
                        child: AppCacheImage(
                          imageUrl: controller.product?.image?.url ?? "",
                          height: getProductImageWidth(context),
                          width: getProductImageWidth(context),
                        ),
                        // child: Image.asset(
                        //   AppAssets.productDetailsImage,
                        //   // productImages[index],
                        //   height: getProductImageWidth(context),
                        //   width: getProductImageWidth(context),
                        //   fit: BoxFit.cover,
                        // ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: AppValues.p8),
              Text(
                controller.product?.name ?? '',
                textAlign: TextAlign.left,
                style: AppTextStyle.interFont(
                  AppValues.f17,
                  color: AppColors.text,
                ),
              ),

              //Rating Star
              const SizedBox(height: AppValues.p7),
              Row(
                children: [
                  AppSvg.productRatingIcon,
                  // Icon(Icons.stars, color: AppColors.primaryThemeColor, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    '4.1',
                    style: AppTextStyle.interFont(AppValues.f12,
                        color: AppColors.neutralGrey700),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    ' (87 Reviews)',
                    style: AppTextStyle.interFont(AppValues.f12,
                        color: AppColors.neutralGrey500),
                  ),
                ],
              ),

              //Price
              const SizedBox(height: AppValues.p7),
              Row(
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '₹${price.toStringAsFixed(0)}',
                    style: AppTextStyle.interFont(AppValues.f14,
                        color: AppColors.neutralGrey700,
                        fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(width: AppValues.p4),
                  Text(
                    '₹40.25',
                    style: AppTextStyle.interFont(AppValues.f10,
                        color: AppColors.neutralGrey400),
                  ),
                  const SizedBox(width: AppValues.p4),
                  Text(
                    '15% OFF',
                    style: AppTextStyle.interFont(AppValues.f10,
                        color: AppColors.primaryThemeColor),
                  ),
                  Spacer(),
                ],
              ),

              const SizedBox(height: AppValues.p13),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        'Color:',
                        style: AppTextStyle.interFont(
                          AppValues.f12,
                          color: AppColors.primaryThemeColor,
                        ),
                      ),
                      const SizedBox(width: AppValues.p4),
                      Text(
                        'Multi Colour',
                        style: AppTextStyle.interFont(AppValues.f12,
                            color: AppColors.text),
                      ),
                    ],
                  ),
                  Text(
                    'Only 5 Left',
                    style: AppTextStyle.interFont(AppValues.f12,
                        color: AppColors.primaryThemeColor,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),

              const SizedBox(height: AppValues.p13),
              _buildSizeChartWidget(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSizeChartWidget() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Size',
              style: AppTextStyle.interFont(AppValues.f14,
                  color: AppColors.text, fontWeight: FontWeight.w600),
            ),
            Text(
              'Size Chart',
              style: AppTextStyle.interFont(AppValues.f12,
                  color: AppColors.neutralGrey500, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        const SizedBox(height: AppValues.p16),
        Row(
          children: ["S", "M", "L", "XL", "XXL"].map((size) {
            return Obx(() {
              final isSelected = size == controller.selectedSize.value;
              return GestureDetector(
                child: Container(
                  alignment: Alignment.center,
                  height: AppValues.p32,
                  margin: EdgeInsets.only(right: AppValues.p8),
                  padding: EdgeInsets.symmetric(
                      horizontal: AppValues.p12, vertical: 0),
                  decoration: BoxDecoration(
                      border: Border.all(
                          color: isSelected
                              ? AppColors.primaryThemeColor
                              : AppColors.neutralGrey400,
                          width: 0.5),
                      borderRadius: BorderRadius.circular(AppValues.p4),
                      color: isSelected
                          ? AppColors.primaryThemeColor
                          : Colors.transparent),
                  child: Text(
                    size,
                    style: AppTextStyle.interFont(
                      AppValues.f13,
                      color: isSelected ? AppColors.whiteColor : AppColors.text,
                    ),
                  ),
                ),
                onTap: () {
                  controller.selectedSize.value = size;
                },
              );
            });
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildEnterDeliveryPinCode() {
    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: AppValues.p24, vertical: AppValues.p5),
      padding: const EdgeInsets.symmetric(horizontal: AppValues.p15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppValues.p8),
        boxShadow: [
          BoxShadow(
            color: AppColors.hex4B5563.withOpacity(0.06),
            blurRadius: AppValues.p16,
            offset: Offset(0, AppValues.p8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppValues.p16),
            child: Text(
              'Delivery Options',
              style: AppTextStyle.interFont(
                AppValues.f14,
                color: AppColors.neutralGrey700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Container(
            height: AppValues.p48,
            padding: EdgeInsets.only(left: 16),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.neutralGrey400, width: 0.5),
              borderRadius: BorderRadius.circular(AppValues.p8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    style: AppTextStyle.interFont(AppValues.f12,
                        color: AppColors.primaryThemeColor),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      // prefixIcon: const Icon(Icons.search),
                      hintText: 'Enter PIN Code',
                      border: OutlineInputBorder(
                        // borderRadius: BorderRadius.all(0),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                TextButton(
                    onPressed: () {
                      print("Check Pincode");
                    },
                    child: Text(
                      'CHECK',
                      style: AppTextStyle.interFont(AppValues.f14,
                          color: AppColors.textPrimaryColor,
                          fontWeight: FontWeight.w500),
                    ))
              ],
            ),
          ),
          const SizedBox(height: AppValues.p16),
        ],
      ),
    );
  }

  Widget _buildDeliverAddressCard() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppValues.p24),
      padding: const EdgeInsets.symmetric(
          vertical: AppValues.p10, horizontal: AppValues.p15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppValues.p8),
        boxShadow: [
          BoxShadow(
            color: AppColors.hex4B5563.withOpacity(0.06),
            blurRadius: AppValues.p16,
            offset: Offset(0, AppValues.p8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Deliver to',
                    style: AppTextStyle.interFont(
                      AppValues.f14,
                      color: AppColors.textPrimaryColor,
                    ),
                  ),
                  const SizedBox(height: AppValues.p3),
                  Text(
                    'New Ashok Nagar - 110096',
                    style: AppTextStyle.interFont(
                      AppValues.f14,
                      color: AppColors.text,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              )),

              //Change Button
              GestureDetector(
                child: Container(
                  height: AppValues.p32,
                  padding: EdgeInsets.symmetric(horizontal: AppValues.p16),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppValues.p4),
                      border: Border.all(
                          color: AppColors.primaryThemeColor, width: 1)),
                  child: Center(
                    child: Text(
                      'Change',
                      style: AppTextStyle.interFont(
                        AppValues.f12,
                        color: AppColors.primaryThemeColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                onTap: () {
                  print("Change Address Tapped");
                },
              ),
            ],
          ),
          const SizedBox(height: AppValues.p20),

          //Delivery Information
          _deliverInfoTile(
              AppSvg.productDetailGetItBuy, "Get it by Wed, May 06"),
          const SizedBox(height: AppValues.p15),

          _deliverInfoTile(AppSvg.productDetailCodAvailable, "COD Available"),
          const SizedBox(height: AppValues.p15),

          _deliverInfoTile(AppSvg.productDetailExchangeReturn,
              "30 Days Exchange / Return Available"),
        ],
      ),
    );
  }

  static Widget _deliverInfoTile(Widget icon, String title) {
    return Row(
      children: [
        icon,
        SizedBox(
          width: AppValues.p10,
        ),
        Text(
          title,
          style: AppTextStyle.interFont(
            AppValues.f14,
            color: AppColors.text,
          ),
        ),
      ],
    );
  }

  Widget _buildProductDetailsCard() {
    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: AppValues.p24, vertical: AppValues.p20),
      padding: const EdgeInsets.symmetric(horizontal: AppValues.p24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppValues.p8),
        boxShadow: [
          BoxShadow(
            color: AppColors.hex4B5563.withOpacity(0.06),
            blurRadius: AppValues.p16,
            offset: Offset(0, AppValues.p8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppValues.p16),
            child: Text(
              'Product Details',
              style: AppTextStyle.interFont(
                AppValues.f14,
                color: AppColors.neutralGrey700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          _productDetailRow("Fabric", "Cotton"),
          _productDetailRow("Length", "Regular"),
          _productDetailRow("Neck", "Coloer Neck"),
          _productDetailRow("Pattern", "HandPrint"),
          const SizedBox(height: AppValues.p18),

          Container(
            color: AppColors.neutralGrey200,
            height: 0.5,
          ),
          // Container(
          //   padding:
          //       EdgeInsets.symmetric(vertical: AppValues.p18, horizontal: 0),
          //   child: Container(
          //     color: AppColors.neutralGrey200,
          //     height: 0.5,
          //   ),
          // ),

          Container(
            height: AppValues.p56,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'View More',
                  style: AppTextStyle.interFont(
                    AppValues.f12,
                    color: AppColors.primaryThemeColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: AppColors.primaryThemeColor,
                  size: 12,
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  static Widget _productDetailRow(String key, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text('• ',
              style: AppTextStyle.interFont(
                AppValues.f14,
                color: AppColors.neutralGrey500,
              )),
          Text(
            "$key",
            style: AppTextStyle.interFont(
              AppValues.f14,
              color: AppColors.neutralGrey500,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppValues.p8),
            child: Text(
              "-",
              style: AppTextStyle.interFont(
                AppValues.f14,
                color: AppColors.neutralGrey700,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              value,
              textAlign: TextAlign.left,
              style: AppTextStyle.interFont(
                AppValues.f14,
                color: AppColors.neutralGrey700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingReviewsCard() {
    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: AppValues.p24, vertical: AppValues.p10),
      padding: const EdgeInsets.symmetric(horizontal: AppValues.p24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppValues.p8),
        boxShadow: [
          BoxShadow(
            color: AppColors.hex4B5563.withOpacity(0.06),
            blurRadius: AppValues.p16,
            offset: Offset(0, AppValues.p8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppValues.p16),
            child: Text(
              'Ratings & Reviews',
              style: AppTextStyle.interFont(
                AppValues.f14,
                color: AppColors.neutralGrey700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Container(
            color: AppColors.neutralGrey200,
            height: 0.5,
          ),
          Container(
            height: AppValues.p75,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    RichText(
                      text: TextSpan(
                        style: AppTextStyle.interFont(AppValues.f24,
                            color: AppColors.text, fontWeight: FontWeight.w500),
                        children: [
                          const TextSpan(text: '4.8'),
                          TextSpan(
                            text: '/5',
                            style: AppTextStyle.interFont(AppValues.f24,
                                color: AppColors.neutralGrey500,
                                fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppValues.p10),
                    Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center, // ✅ Center content
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          'Overall Rating',
                          style: AppTextStyle.interFont(AppValues.f14,
                              color: AppColors.neutralGrey700,
                              fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: AppValues.p3),
                        Text(
                          '574 Ratings',
                          style: AppTextStyle.interFont(
                            AppValues.f12,
                            color: AppColors.neutralGrey700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                //Change Button
                GestureDetector(
                  child: Container(
                    height: AppValues.p32,
                    padding: EdgeInsets.symmetric(horizontal: AppValues.p16),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppValues.p4),
                        border: Border.all(
                            color: AppColors.primaryThemeColor, width: 1)),
                    child: Center(
                      child: Text(
                        'Rate',
                        style: AppTextStyle.interFont(
                          AppValues.f12,
                          color: AppColors.primaryThemeColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  onTap: () {
                    print("Rate Product button tapped");
                  },
                ),
              ],
            ),
          ),
          Container(
            color: AppColors.neutralGrey200,
            height: 0.5,
          ),
          ProductRatingView(),
          Container(
            color: AppColors.neutralGrey200,
            height: 0.5,
          ),
          GestureDetector(
            child: Container(
              height: AppValues.p56,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'View All 76 Reviews',
                    style: AppTextStyle.interFont(
                      AppValues.f12,
                      color: AppColors.primaryThemeColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: AppColors.primaryThemeColor,
                    size: 12,
                  )
                ],
              ),
            ),
            onTap: () {
              Get.toNamed(AppRoutes.reviewsList);
            },
          )
        ],
      ),
    );
  }
}
