import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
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
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomeAppBar(),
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
                  HomeTrending(),
                  HomeShopByOccasion(),
                  HomeApparelExclusive(),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.category), label: 'Categories'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: 'Order'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'WhatsApp'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
