import 'package:flutter/material.dart';
import 'package:timelines/timelines.dart';

class TrackOrderStatusScreen extends StatefulWidget {
  @override
  _TrackOrderStatusScreenState createState() => _TrackOrderStatusScreenState();
}

class _TrackOrderStatusScreenState extends State<TrackOrderStatusScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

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

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) {
        return FixedTimeline.tileBuilder(
          builder: TimelineTileBuilder.connected(
            connectionDirection: ConnectionDirection.before,
            itemCount: statuses.length,
            contentsBuilder: (_, index) => Padding(
              padding: EdgeInsets.only(left: 8, bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(statuses[index]["title"]!,
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(statuses[index]["time"]!,
                      style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            connectorBuilder: (_, index, __) {
              return SolidLineConnector(
                color: index < _animation.value * statuses.length
                    ? Colors.brown
                    : Colors.grey.shade400,
              );
            },
            indicatorBuilder: (_, index) {
              return DotIndicator(
                color: index < _animation.value * statuses.length
                    ? Colors.brown
                    : Colors.grey.shade400,
                size: 20,
              );
            },
          ),
        );
      },
    );
  }
}
