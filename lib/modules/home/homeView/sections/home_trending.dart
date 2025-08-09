import 'package:flutter/material.dart';
import 'package:handmark_customer_app/helpers/helper.dart';
import 'package:handmark_customer_app/modules/home/homeView/sections/home_trending_product_card.dart';

class HomeTrending extends StatelessWidget {
  final String? sectionTitle;

  const HomeTrending({Key? key, required this.sectionTitle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final trending = [
      {'label': 'Handicrafts Paradise', 'price': '₹589'},
      {'label': 'Handcrafted Ethnic Bullock', 'price': '₹809'},
      {'label': 'HM handloom cotton', 'price': '₹809'},
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
              horizontal: AppValues.p24, vertical: AppValues.p8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(sectionTitle ?? "",
                  style: AppTextStyle.interFont(AppValues.f16,
                      color: AppColors.textPrimaryColor,
                      fontWeight: FontWeight.w600)),
              TextButton(
                  onPressed: () {},
                  child: Text(
                    'View All',
                    style: AppTextStyle.interFont(
                      AppValues.f12,
                      color: AppColors.primaryThemeColor,
                    ),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: AppValues.p205,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
            itemCount: trending.length,
            separatorBuilder: (_, __) => SizedBox(width: AppValues.p16),
            itemBuilder: (context, index) {
              final item = trending[index];
              return HomeTrendingProductCard(
                imageUrl:
                    "https://m.media-amazon.com/images/I/71oQulSnm3L._AC_UF894,1000_QL80_.jpg",
                title: "Handicrafts Paradise Rajasthani Marble Mobile ",
                sellingPrice: "589",
                originalPrice: "98",
                discount: "15%",
                rating: "4.4",
                reviews: "412",
                isTopSeller: true,
              );
            },
          ),
        ),
      ],
    );
  }
}
