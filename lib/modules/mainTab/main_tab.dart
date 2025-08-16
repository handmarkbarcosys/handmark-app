import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';
import 'package:handmark_customer_app/modules/categories/categoryView/category_view.dart';
import 'package:handmark_customer_app/modules/mainTab/main_tab_controller.dart';
import '../home/homeView/home_view.dart';
import '../home/homeView/home_binding.dart';
import '../home/homeView/sections/side_menu.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../orders/orderList/orders_view.dart';
import '../profile/profile_view.dart';
import '../whatsApp/whatsapp_view.dart';

class MainTabView extends GetView<MainTabController> {
  const MainTabView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final List<Widget> pages = [
      HomeView(onTapMenu: () => controller.openDrawer()),
      const CategoryView(),
      OrdersView(onTapMenu: () => controller.openDrawer()),
      // const OrdersView(),
      const WhatsAppTabView(),
      const ProfileView(),
    ];

    return Scaffold(
      key: controller.scaffoldKey, // ✅ add this
      drawer: const SideMenu(),
      drawerScrimColor: AppColors.primaryThemeColor.withOpacity(0.1),
      drawerEdgeDragWidth: size.width * 0.7633,
      body: Obx(() => IndexedStack(
            index: controller.currentIndex.value,
            children: pages,
          )),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeTab,
          selectedItemColor: AppColors.primaryThemeColor,
          unselectedItemColor: Colors.grey,
          items: List.generate(5, (index) {
            return BottomNavigationBarItem(
              icon: _getTabIcon(index, controller.currentIndex.value == index),
              label: _getTabLabel(index),
            );
          }),
        ),
      ),
    );
  }

  Widget _getTabIcon(int index, bool isSelected) {
    final icons = [
      AppSvg.tabHome,
      AppSvg.tabCategories,
      AppSvg.tabOrder,
      AppSvg.tabWhatApp,
      AppSvg.tabProfile,
    ];

    return ColorFiltered(
      colorFilter: ColorFilter.mode(
        isSelected ? AppColors.primaryThemeColor : AppColors.textPrimaryColor,
        BlendMode.srcIn,
      ),
      child: icons[index],
    );
  }

  String _getTabLabel(int index) {
    return ['Home', 'Categories', 'Orders', 'Chat', 'Profile'][index];
  }
}

// // Placeholder views for other tabs
// class CategoriesView extends StatelessWidget {
//   const CategoriesView({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Categories'),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//       ),
//       body: const Center(
//         child: Text(
//           'Categories View',
//           style: TextStyle(fontSize: 24),
//         ),
//       ),
//     );
//   }
// }

// class OrdersView extends StatelessWidget {
//   const OrdersView({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Orders'),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//       ),
//       body: const Center(
//         child: Text(
//           'Orders View',
//           style: TextStyle(fontSize: 24),
//         ),
//       ),
//     );
//   }
// }

// class ChatView extends StatelessWidget {
//   const ChatView({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Chat'),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//       ),
//       body: const Center(
//         child: Text(
//           'Chat View',
//           style: TextStyle(fontSize: 24),
//         ),
//       ),
//     );
//   }
// }

// class ProfileView extends StatelessWidget {
//   const ProfileView({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Profile'),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//       ),
//       body: const Center(
//         child: Text(
//           'Profile View',
//           style: TextStyle(fontSize: 24),
//         ),
//       ),
//     );
//   }
// }
