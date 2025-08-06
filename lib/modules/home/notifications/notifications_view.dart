import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/app_color.dart';
import 'package:handmark_customer_app/helpers/app_text_style.dart';
import 'package:handmark_customer_app/helpers/app_values.dart';
import 'package:handmark_customer_app/helpers/helper.dart';
import 'package:intl/intl.dart';
import 'notifications_controller.dart';

class NotificationsView extends GetView<NotificationsController> {
  const NotificationsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.secondaryColour,
      elevation: 0,
      scrolledUnderElevation: 0,
      // leadingWidth: AppValues.p56,
      leading: IconButton(
        padding: EdgeInsets.only(left: AppValues.p20),
        iconSize: AppValues.f36,
        icon: Image.asset(AppAssets.backArrow),
        onPressed: () => Get.back(),
      ),
      title: Text(
        'Notification',
        style: AppTextStyle.interFont(
          AppValues.f16,
          color: AppColors.textPrimaryColor,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: false,
    );
  }

  Widget _buildBody() {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(
          child: CircularProgressIndicator(
            color: AppColors.primaryThemeColor,
          ),
        );
      }

      if (controller.notifications.isEmpty) {
        return _buildEmptyState();
      }

      return _buildNotificationsList();
    });
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppValues.p20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Bell icon with vibration lines
            // AppSvg.noNotifications,
            Image.asset(
              AppAssets.noNotificationsBell,
              width: AppValues.p100,
              fit: BoxFit.fitWidth,
            ),
            SizedBox(height: AppValues.p24),
            Text(
              'No Notification yet',
              style: AppTextStyle.interFont(
                AppValues.f20,
                color: AppColors.black100,
              ),
            ),
            SizedBox(height: AppValues.p24),
            _buildExploreButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildExploreButton() {
    final size = MediaQuery.of(Get.context!).size;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
      // width: size.width * 0.5,
      height: AppValues.p50,
      child: ElevatedButton(
        onPressed: controller.exploreCategories,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryThemeColor,
          foregroundColor: AppColors.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppValues.r25),
          ),
          elevation: 0,
        ),
        child: Text(
          'Explore Categories',
          style: AppTextStyle.interFont(
            AppValues.f16,
            color: AppColors.whiteColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  List<String> getDateLabels() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final twoDaysAgo = today.subtract(const Duration(days: 2));

    final dateFormat = DateFormat('dd MMM yyyy');

    return [
      'Today',
      'Yesterday',
      dateFormat.format(twoDaysAgo),
    ];
  }

  Widget _buildNotificationsList() {
    final days = getDateLabels();
    return ListView.builder(
      padding: EdgeInsets.all(AppValues.p16),
      itemCount: days.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            _buildNotificationSection(days[index]),
            Container(
              height: 1,
              color: AppColors.textPrimaryColor.withOpacity(0.2),
            ),
            _buildNotificationsSectionList(controller.notifications),
          ],
        );
        // final notification = controller.notifications[index];
        return _buildNotificationsSectionList(controller.notifications);
      },
    );
  }

  Widget _buildNotificationSection(String dayName) {
    return Container(
      height: AppValues.p50,
      // padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            dayName,
            style: AppTextStyle.interFont(
              AppValues.f16,
              color: AppColors.black100,
            ),
          ),
          GestureDetector(
            child: Text(
              'Mark all as read',
              style: AppTextStyle.interFont(
                AppValues.f16,
                color: AppColors.primaryThemeColor,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildNotificationsSectionList(List<NotificationItem> notifications) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(vertical: AppValues.p10),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return _buildNotificationCard(notification);
      },
    );
  }

  Widget _buildNotificationCard(NotificationItem notification) {
    return Container(
      // margin: EdgeInsets.only(bottom: AppValues.p12),
      padding: EdgeInsets.symmetric(vertical: AppValues.p18),
      color: notification.isRead ? Colors.transparent : AppColors.hexF7F7F7,
      // decoration: BoxDecoration(
      //   color: AppColors.whiteColor,
      //   borderRadius: BorderRadius.circular(AppValues.r12),
      //   border: Border.all(
      //     color: notification.isRead
      //         ? AppColors.neutralGrey400
      //         : AppColors.primaryThemeColor,
      //     width: notification.isRead ? 1 : 2,
      //   ),
      //   boxShadow: [
      //     BoxShadow(
      //       color: Colors.black.withOpacity(0.05),
      //       blurRadius: AppValues.r8,
      //       offset: Offset(0, 2),
      //     ),
      //   ],
      // ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Notification icon
          Container(
            width: AppValues.p54,
            height: AppValues.p54,
            decoration: BoxDecoration(
              color: AppColors.hexBDBDBD,
              // color: notification.isRead
              //     ? AppColors.neutralGrey400
              //     : AppColors.primaryThemeColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.notifications,
              color: AppColors.whiteColor,
              size: AppValues.f20,
            ),
          ),
          SizedBox(width: AppValues.p12),
          // Notification content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        notification.title,
                        style: AppTextStyle.interFont(
                          AppValues.f16,
                          color: AppColors.black100,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      _formatTimestamp(notification.timestamp),
                      style: AppTextStyle.interFont(
                        AppValues.f14,
                        color: AppColors.neutralGrey400,
                        // fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppValues.p4),
                Text(
                  notification.message,
                  style: AppTextStyle.interFont(
                    AppValues.f12,
                    color: AppColors.textPrimaryColor,
                    // fontWeight: FontWeight.normal,
                  ),
                ),
                // SizedBox(height: AppValues.p8),
                // Text(
                //   _formatTimestamp(notification.timestamp),
                //   style: AppTextStyle.interFont(
                //     AppValues.f12,
                //     color: AppColors.neutralGrey400,
                //     fontWeight: FontWeight.normal,
                //   ),
                // ),
              ],
            ),
          ),
          // // Unread indicator
          // if (!notification.isRead)
          //   Container(
          //     width: AppValues.p8,
          //     height: AppValues.p8,
          //     decoration: BoxDecoration(
          //       color: AppColors.primaryThemeColor,
          //       shape: BoxShape.circle,
          //     ),
          //   ),
        ],
      ),
    );
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    return '1h';

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}
