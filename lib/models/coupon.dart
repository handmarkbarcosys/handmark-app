import 'package:get/get.dart';

class Coupon {
  final String code;
  final String description;
  var isExpanded = false.obs;

  Coupon({
    required this.code,
    required this.description,
  });
}
