import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../base/base_controller.dart';

class WriteReviewController extends BaseController {
  RxString otp = ''.obs;
  RxBool isValidFields = false.obs;
  bool arePermissionsGranted = false;
  final images = <XFile>[].obs;
  final picker = ImagePicker();

  // Controller logic here
  Future<void> submitReview() async {}

  void removeImage(int index) {
    images.removeAt(index);
  }

  Future<void> requestPermissions() async {
    // Get the platform (Android or iOS)
    if (Platform.isAndroid) {
      final androidVersion = int.tryParse(Platform.version.split(" ")[0]) ?? 0;

      // Permissions to request
      final permissions = <Permission>[
        Permission.camera,
        Permission.storage, // For devices below Android 11
        Permission.photos, // For Android 11 and above (media access)
      ];

      if (androidVersion >= 11) {
        // Android 11 and above: Request Camera and Photos (media access)
        final statuses = await [
          Permission.camera,
          Permission.photos,
        ].request();
        checkPermissionStatuses(statuses);
      } else {
        // Below Android 11: Request Camera and Storage
        final statuses = await permissions.request();
        checkPermissionStatuses(statuses);
      }
    } else if (Platform.isIOS) {
      // iOS: Request Camera and Photos
      final statuses = await [
        Permission.camera,
        Permission.photos,
      ].request();
      checkPermissionStatuses(statuses);
    }
  }

  void checkPermissionStatuses(Map<Permission, PermissionStatus> statuses) {
    // Check the results for each permission
    if (statuses[Permission.camera]?.isGranted == true &&
        (statuses[Permission.storage]?.isGranted == true ||
            statuses[Permission.photos]?.isGranted == true)) {
      print("All required permissions granted.");
      arePermissionsGranted = true; // Update global variable
    } else if (statuses[Permission.camera]?.isDenied == true &&
        (statuses[Permission.storage]?.isDenied == true ||
            statuses[Permission.photos]?.isDenied == true)) {
      arePermissionsGranted = false;
      requestPermissions();
    } else if (statuses[Permission.camera]?.isPermanentlyDenied == true ||
        statuses[Permission.storage]?.isPermanentlyDenied == true ||
        statuses[Permission.photos]?.isPermanentlyDenied == true) {
      // Open app settings if permission is permanently denied
      openAppSettings();
      arePermissionsGranted = false; // Update global variable
    } else {
      arePermissionsGranted = false; // Update global variable
    }
  }
}
