import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';
import 'home_controller.dart';
import 'sections/home_app_bar.dart';
import 'sections/home_search_bar.dart';
import 'sections/home_categories.dart';
import 'sections/home_banner.dart';
import 'sections/home_from_heartland.dart';
import 'sections/home_exclusives.dart';
import 'sections/home_deal_of_day.dart';
import 'sections/home_trending.dart';
import 'sections/home_shop_by_occasion.dart';
import 'sections/home_apparel_exclusive.dart';

class HomeView extends GetView<HomeController> {
  final VoidCallback? onTapMenu;

  const HomeView({Key? key, this.onTapMenu}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: HomeAppBar(
        onTap: onTapMenu,
      ),
      body: Column(
        children: [
          HomeSearchBar(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HomeCategories(),
                  HomeBanner(),
                  HomeFromHeartland(),
                  HomeExclusives(),
                  HomeDealOfDay(),
                  HomeTrending(
                    sectionTitle: "Top Top Trending",
                  ),
                  HomeShopByOccasion(),
                  HomeApparelExclusive(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
