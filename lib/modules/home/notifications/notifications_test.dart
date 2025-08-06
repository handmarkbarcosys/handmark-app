import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'notifications_controller.dart';

void main() {
  group('NotificationsController Tests', () {
    late NotificationsController controller;

    setUp(() {
      controller = NotificationsController();
    });

    tearDown(() {
      Get.reset();
    });

    test('should initialize with empty notifications list', () {
      expect(controller.notifications.length, 0);
    });

    test('should initialize with loading state false', () {
      expect(controller.isLoading.value, false);
    });

    test('should load notifications and set loading state', () async {
      // Start loading
      controller.loadNotifications();
      
      // Should be loading initially
      expect(controller.isLoading.value, true);
      
      // Wait for the async operation to complete
      await Future.delayed(Duration(milliseconds: 1100));
      
      // Should not be loading after completion
      expect(controller.isLoading.value, false);
      
      // Should have empty notifications list (as per current implementation)
      expect(controller.notifications.length, 0);
    });

    test('should create notification item correctly', () {
      final notification = NotificationItem(
        id: '1',
        title: 'Test Title',
        message: 'Test Message',
        timestamp: DateTime.now(),
        isRead: false,
      );

      expect(notification.id, '1');
      expect(notification.title, 'Test Title');
      expect(notification.message, 'Test Message');
      expect(notification.isRead, false);
    });
  });
} 