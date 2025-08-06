import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:handmark_customer_app/helpers/helper.dart';
import 'package:handmark_customer_app/helpers/app_assets.dart';

class HomeDealOfDay extends StatelessWidget {
  const HomeDealOfDay({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final catCellSize =
        ((size.width - ((AppValues.p24 * 2) + (AppValues.p6 * 3))) / 4);

    final products = [
      {'label': 'Handloom Printed Saree'},
      {'label': 'Mens Kurta With Crochet'},
      {'label': 'Cotton Embroidery Chikankari'},
      {'label': 'Printed Cotton Embroidery'},
      {'label': 'Handloom Printed Saree'},
      {'label': 'Mens Kurta With Crochet'},
      {'label': 'Cotton Embroidery Chikankari'},
      {'label': 'Printed Cotton Embroidery'},
    ];

    final category = [
      {'label': 'Clothing'},
      {'label': 'Home and Living'},
      {'label': 'Jewellary'},
      {'label': 'Bags & Purses'},
    ];

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppValues.p24,
      ),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.dealOfDayBgImage),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            // transformAlignment: Alignment.center,
            height: AppValues.p92,

            child: Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Deal of the day',
                          style: AppTextStyle.interFont(
                            AppValues.f16,
                            color: AppColors.primaryThemeColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: AppValues.p10),
                        Container(
                          height: AppValues.p24,
                          decoration: BoxDecoration(
                            color: AppColors.primaryThemeColor,
                            borderRadius: BorderRadius.circular(AppValues.r2),
                          ),

                          // color: AppColors.primaryThemeColor,
                          padding:
                              EdgeInsets.symmetric(horizontal: AppValues.p10),
                          child: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '14 ',
                                  style: AppTextStyle.interFont(
                                    AppValues.f14,
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text: 'HRS ',
                                  style: AppTextStyle.interFont(
                                    AppValues.f12,
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text: '15 ',
                                  style: AppTextStyle.interFont(
                                    AppValues.f14,
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text: 'MIN ',
                                  style: AppTextStyle.interFont(
                                    AppValues.f12,
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text: '04 ',
                                  style: AppTextStyle.interFont(
                                    AppValues.f14,
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text: 'SEC',
                                  style: AppTextStyle.interFont(
                                    AppValues.f12,
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Image.asset(
                    AppAssets.dealOfDayHandCraftTrans,
                    width: AppValues.p130,
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: AppValues.p16),
            // padding: EdgeInsets.symmetric(horizontal: AppValues.p16),
            child: SizedBox(
              height: ((AppValues.p265 * 2) +
                  (AppValues.p16 * 2)), // itemHeight * 2 + spacing
              child: GridView.builder(
                scrollDirection: Axis.horizontal,
                // shrinkWrap: true,
                // physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppValues.p16,
                  mainAxisSpacing: AppValues.p16,
                  childAspectRatio: 1.6459, // Adjust for 210px height
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return Container(
                    // width:
                    //     ((size.width - ((AppValues.p24 * 2) + AppValues.p16)) /
                    //         2),
                    decoration: BoxDecoration(
                      color: Colors.brown[50],
                      borderRadius: BorderRadius.circular(AppValues.r12),
                    ),
                    child: Column(
                      // mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: AppValues.p210,
                          width: double.infinity,
                          // width: ((size.width -
                          // ((AppValues.p24 * 2) + AppValues.p16)) /
                          // 2),
                          decoration: BoxDecoration(
                            color: Colors.brown[200],
                            borderRadius:
                                BorderRadius.all(Radius.circular(AppValues.r4)),
                          ),
                          child: Icon(Icons.image,
                              size: 60, color: Colors.brown[400]),
                        ),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                                bottom: AppValues.p2,
                                left: AppValues.p5,
                                right: AppValues.p5,
                                top: AppValues.p5),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(product['label'] as String,
                                    maxLines: 1,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(fontSize: AppValues.f12)),
                                SizedBox(height: AppValues.p4),
                                Container(
                                    height: AppValues.p19,
                                    padding: EdgeInsets.symmetric(
                                        horizontal: AppValues.p5,
                                        vertical: AppValues.p2),
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryThemeColor,
                                      borderRadius:
                                          BorderRadius.circular(AppValues.r2),
                                    ),
                                    child: Text(
                                      'Upto 40% OFF',
                                      style: AppTextStyle.interFont(
                                          AppValues.f10,
                                          color: AppColors.whiteColor),
                                    )),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(
            height: AppValues.p10,
          ),
          //Deal Categories

          SizedBox(
            height: 120,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: category.length,
              separatorBuilder: (_, __) => SizedBox(width: AppValues.p6),
              itemBuilder: (context, index) {
                final state = category[index];
                return SizedBox(
                  width: catCellSize,
                  child: Column(
                    children: [
                      Container(
                        height: catCellSize,
                        width: catCellSize,
                        decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.all(
                                Radius.circular(AppValues.r8))),
                      ),
                      Text(state['label'] as String,
                          maxLines: 2, // allow 2 lines
                          overflow: TextOverflow.ellipsis,
                          softWrap: true,
                          textAlign: TextAlign.center,
                          style: AppTextStyle.interFont(
                            AppValues.f12,
                            color: AppColors.text,
                          )),
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
