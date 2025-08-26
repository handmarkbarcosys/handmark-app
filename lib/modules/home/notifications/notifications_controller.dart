import 'package:get/get.dart';
import '../../../base/base_controller.dart';

class NotificationsController extends BaseController {
  // Observable variables
  final RxList<NotificationItem> notifications = <NotificationItem>[].obs;
  final RxBool isLoading = false.obs;
  // final RxBool displayNotifications = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
  }

  void loadNotifications() {
    isLoading.value = true;

    // Simulate API call delay
    Future.delayed(Duration(milliseconds: 1000), () {
      // For now, we'll keep the list empty to show the empty state
      // You can uncomment the lines below to add sample notifications for testing
      notifications.clear();

      Future.delayed(Duration(milliseconds: 1000), () {
        // Sample notifications for testing (uncomment to test with data)
        notifications.addAll([
          NotificationItem(
            id: '1',
            title: 'New Order Update',
            message: 'Your order #12345 has been shipped and is on its way!',
            timestamp: DateTime.now().subtract(Duration(hours: 2)),
            isRead: false,
          ),
          NotificationItem(
            id: '2',
            title: 'Special Offer',
            message: 'Get 20% off on all handcrafted items this weekend!',
            timestamp: DateTime.now().subtract(Duration(days: 1)),
            isRead: true,
          ),
          NotificationItem(
            id: '3',
            title: 'Welcome to HandMark',
            message:
                'Thank you for joining our community of handcrafted products!',
            timestamp: DateTime.now().subtract(Duration(days: 3)),
            isRead: true,
          ),
        ]);
      });

      isLoading.value = false;
    });
  }

  void exploreCategories() {
    // Navigate to categories screen
    Get.back(); // Go back to previous screen
  }
}

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final DateTime timestamp;
  final bool isRead;
  final String? imageUrl;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    this.isRead = false,
    this.imageUrl,
  });
}
