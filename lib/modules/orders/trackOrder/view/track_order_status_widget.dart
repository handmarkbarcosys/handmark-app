import 'package:flutter/material.dart';
import 'package:handmark_customer_app/helpers/helper.dart';
import 'package:timelines/timelines.dart';

class TrackOrderStatusScreen extends StatefulWidget {
  @override
  _TrackOrderStatusScreenState createState() => _TrackOrderStatusScreenState();
}

class _TrackOrderStatusScreenState extends State<TrackOrderStatusScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  int currentStep = 2; // Example: till Shipped

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: Duration(seconds: 2));
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final statuses = [
      {"title": "Order Placed", "time": "23 Aug 2025, 04:25 PM"},
      {"title": "In Progress", "time": "23 Aug 2025, 04:25 PM"},
      {"title": "Shipped", "time": "23 Aug 2025, 04:25 PM"},
      {"title": "Delivered", "time": "23 Aug 2025, 04:25 PM"},
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: List.generate(statuses.length, (index) {
          bool isCompleted = index <= currentStep;
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  // Icon
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isCompleted
                          ? AppColors.primaryThemeColor
                          : AppColors.hexBDBDBD,
                    ),
                    child: Icon(
                      Icons.check,
                      size: 14,
                      color: Colors.white,
                    ),
                  ),
                  // Animated line
                  if (index != statuses.length - 1)
                    AnimatedBuilder(
                      animation: _animation,
                      builder: (context, child) {
                        return Container(
                          width: 2,
                          height: 40 * _animation.value,
                          color: index < currentStep
                              ? AppColors.primaryThemeColor
                              : AppColors.hexBDBDBD,
                        );
                      },
                    ),
                ],
              ),
              SizedBox(width: 12),
              // Text content
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    statuses[index]["title"]!,
                    style: AppTextStyle.interFont(
                      AppValues.f16,
                      // color: AppColors.text
                      // fontWeight: FontWeight.bold,
                      color: isCompleted
                          ? AppColors.primaryThemeColor
                          : AppColors.text,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "23 Aug 2025, 04:25 PM",
                    style: AppTextStyle.interFont(AppValues.f12,
                        color: AppColors.text
                        // fontWeight: FontWeight.bold,
                        // color: isCompleted
                        //     ? AppColors.primaryThemeColor
                        //     : AppColors.hexBDBDBD,
                        ),
                  ),
                ],
              ),
              Spacer(),
              _buildOrderStatusIcon(status: statuses[index]["title"]!),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildOrderStatusIcon({required String status}) {
    if (status == 'In Progress') {
      return AppSvg.orderStatusInProgress;
    } else if (status == 'Shipped') {
      return AppSvg.orderStatusShipped;
    } else if (status == 'Delivered') {
      return AppSvg.orderStatusDelivered;
    } else {
      return AppSvg.orderStatusPlaced;
    }
  }
}

// FixedTimeline library animation code
    // return Container(
    //   color: Colors.red,
    //   child: AnimatedBuilder(
    //     animation: _animation,
    //     builder: (context, _) {
    //       return FixedTimeline.tileBuilder(
    //         direction: Axis.horizontal,
    //         builder: TimelineTileBuilder.connected(
    //           connectionDirection: ConnectionDirection.before,
    //           itemCount: statuses.length,
    //           contentsBuilder: (_, index) => Padding(
    //             padding: EdgeInsets.only(left: 8, bottom: AppValues.p30),
    //             child: Column(
    //               crossAxisAlignment: CrossAxisAlignment.start,
    //               children: [
    //                 Text(statuses[index]["title"]!,
    //                     style: TextStyle(
    //                         fontWeight: FontWeight.bold, fontSize: 16)),
    //                 Text(statuses[index]["time"]!,
    //                     style: TextStyle(color: Colors.grey)),
    //               ],
    //             ),
    //           ),
    //           connectorBuilder: (_, index, __) {
    //             return SolidLineConnector(
    //               color: index < _animation.value * statuses.length
    //                   ? Colors.brown
    //                   : Colors.grey.shade400,
    //             );
    //           },
    //           indicatorBuilder: (_, index) {
    //             return DotIndicator(
    //               color: index < _animation.value * statuses.length
    //                   ? Colors.brown
    //                   : Colors.grey.shade400,
    //               size: 20,
    //             );
    //           },
    //         ),
    //       );
    //     },
    //   ),
    // );

