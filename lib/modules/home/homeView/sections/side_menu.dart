import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

import '../../../../app_routes.dart';
import '../../../../helpers/user_preferences.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: AppColors.whiteColor,
        padding: EdgeInsets.symmetric(horizontal: AppValues.p20),
        child: SafeArea(
          // top: false,
          child: Column(
            children: [
              _buildCloseButton(),
              SizedBox(height: AppValues.p30),

              // Profile Section
              _buildProfileSection(),
              SizedBox(height: AppValues.p30),

              // Menu Items
              Expanded(
                child: _buildMenuItems(),
              ),

              // Logout Section
              _buildLogoutSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCloseButton() {
    return Container(
      height: AppValues.p45,
      child: Row(
        children: [Image.asset(AppAssets.sideMenuClose), Spacer()],
      ),
    );
  }

  Widget _buildProfileSection() {
    return Container(
      height: AppValues.p50,
      // padding: EdgeInsets.all(AppValues.p20),
      child: Row(
        children: [
          // Profile Picture with Border
          Container(
            width: AppValues.p46,
            height: AppValues.p46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.hex2E2E2E,
                width: 0.5,
              ),
            ),
            child: CircleAvatar(
              radius: AppValues.p23,
              backgroundColor: Colors.grey[300],
              child: Icon(
                Icons.person,
                size: 30,
                color: Colors.grey[600],
              ),
            ),
          ),

          SizedBox(width: AppValues.p15),

          // Profile Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mr. Nikhil',
                  style: AppTextStyle.interFont(
                    AppValues.f20,
                    color: AppColors.textPrimaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: AppValues.p1),
                Row(
                  children: [
                    Text(
                      'Verified Profile',
                      style: AppTextStyle.interFont(
                        AppValues.f13,
                        color: AppColors.hex8F959E,
                      ),
                    ),
                    SizedBox(width: AppValues.p4),
                    Icon(
                      Icons.verified,
                      size: 16,
                      color: Colors.green,
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Orders Button
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppValues.p12,
              vertical: AppValues.p6,
            ),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(AppValues.r8),
            ),
            child: Text(
              '3 Orders',
              style: AppTextStyle.interFont(
                AppValues.f12,
                color: AppColors.neutralGrey500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItems() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _buildMenuItem(
          icon: AppSvg.sideMenuAccount,
          title: 'Account Information',
        ),
        _buildMenuItem(
          icon: AppSvg.sideMenuPassword,
          title: 'Password',
        ),
        _buildMenuItem(
          icon: AppSvg.sideMenuOrder,
          title: 'Order',
        ),
        _buildMenuItem(
          icon: AppSvg.sideMenuWallet,
          title: 'My Wallet',
        ),
        _buildMenuItem(
          icon: AppSvg.sideMenuWishlist,
          title: 'Wishlist',
        ),
        _buildMenuItem(
          icon: AppSvg.sideMenuSetting,
          title: 'Settings',
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required Widget icon,
    required String title,
    Widget? trailing,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: AppValues.p5),
      height: AppValues.p45,
      child: Row(
        children: [
          icon,
          SizedBox(
            width: AppValues.p10,
          ),
          Text(
            title,
            style: AppTextStyle.interFont(
              AppValues.f16,
              color: AppColors.primaryThemeColor,
            ),
          )
        ],
      ),
    );
    // return ListTile(
    //   leading: icon,
    //   title: Text(
    //     title,
    //     style: AppTextStyle.interFont(
    //       AppValues.f16,
    //       color: AppColors.textPrimaryColor,
    //       // fontWeight: FontWeight.w500,
    //     ),
    //   ),
    //   trailing: trailing,
    //   onTap: () {
    //     // Handle menu item tap
    //   },
    // );
  }

  Widget _buildLogoutSection() {
    return InkWell(
      onTap: () {
        UserPreferences.clearAll();
        Get.offAllNamed(AppRoutes.login);
      },
      child: Container(
        margin: EdgeInsets.only(bottom: AppValues.p5),
        height: AppValues.p45,
        child: Row(
          children: [
            AppSvg.sideMenuLogOut,
            SizedBox(
              width: AppValues.p10,
            ),
            Text(
              'Logout',
              style: AppTextStyle.interFont(
                AppValues.f16,
                color: Colors.red,
              ),
            )
          ],
        ),
      ),
    );
    // return Container(
    //   padding: EdgeInsets.all(AppValues.p20),
    //   child: ListTile(
    //     leading: AppSvg.sideMenuLogOut,
    //     title: Text(
    //       'Logout',
    //       style: AppTextStyle.interFont(
    //         AppValues.f16,
    //         color: Colors.red,
    //         // fontWeight: FontWeight.w500,
    //       ),
    //     ),
    //     onTap: () {
    //       // Handle logout
    //     },
    //   ),
    // );
  }
}
