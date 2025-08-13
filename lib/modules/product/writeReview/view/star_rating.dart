import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

class SvgStarRating extends StatefulWidget {
  final double initialRating;
  final int starCount;
  final double starSize;
  final Color fillColor;
  final Color emptyColor;
  final ValueChanged<double> onRatingChanged;

  const SvgStarRating({
    super.key,
    this.initialRating = 0.0,
    this.starCount = 5,
    this.starSize = 30,
    this.fillColor = Colors.orange,
    this.emptyColor = const Color(0xFFCCCCCC),
    required this.onRatingChanged,
  });

  @override
  State<SvgStarRating> createState() => _SvgStarRatingState();
}

class _SvgStarRatingState extends State<SvgStarRating> {
  late double _rating;

  @override
  void initState() {
    super.initState();
    _rating = widget.initialRating;
  }

  void _updateRating(Offset localPosition, double width) {
    double unit = width / widget.starCount;
    double rawRating = (localPosition.dx / unit);

    // Round to nearest 0.1 step
    double stepRating = (rawRating * 10).ceil() / 10;

    if (stepRating < 0) stepRating = 0;
    if (stepRating > widget.starCount) stepRating = widget.starCount.toDouble();

    setState(() => _rating = stepRating);
    widget.onRatingChanged(_rating);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanDown: (details) {
        final box = context.findRenderObject() as RenderBox;
        _updateRating(details.localPosition, box.size.width);
      },
      onPanUpdate: (details) {
        final box = context.findRenderObject() as RenderBox;
        _updateRating(details.localPosition, box.size.width);
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(widget.starCount, (index) {
          double fillPercent = (_rating - index).clamp(0, 1); // 0.0 → 1.0 fill

          return SizedBox(
            width: widget.starSize,
            height: widget.starSize,
            child: Stack(
              children: [
                // Empty star (background)
                AppSvg.writeReviewEmmptyStarWithColor(widget.emptyColor),
                // Filled star (foreground) clipped by percentage
                ClipRect(
                  clipper: _StarClipper(fillPercent),
                  child:
                      AppSvg.writeReviewEmmptyStarWithColor(widget.fillColor),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _StarClipper extends CustomClipper<Rect> {
  final double fillPercent;
  _StarClipper(this.fillPercent);

  @override
  Rect getClip(Size size) {
    return Rect.fromLTRB(0, 0, size.width * fillPercent, size.height);
  }

  @override
  bool shouldReclip(covariant _StarClipper oldClipper) {
    return oldClipper.fillPercent != fillPercent;
  }
}
