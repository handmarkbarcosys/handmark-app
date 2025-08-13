import 'package:flutter/material.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

class ReviewListCard extends StatelessWidget {
  final String avatar;
  final String name;
  final String date;
  final double rating;
  final String review;

  const ReviewListCard({
    super.key,
    required this.avatar,
    required this.name,
    required this.date,
    required this.rating,
    required this.review,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top row with avatar + name + rating
        Row(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            ClipOval(
              child: Image.asset(
                avatar,
                width: AppValues.p40,
                height: AppValues.p40,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: AppValues.p10),

            // Name, date & review
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name + rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        name,
                        style: AppTextStyle.interFont(
                          AppValues.p15,
                          fontWeight: FontWeight.w500,
                          color: AppColors.hex1D1E20,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            rating.toStringAsFixed(1),
                            style: AppTextStyle.interFont(
                              AppValues.p15,
                              fontWeight: FontWeight.w500,
                              color: AppColors.hex1D1E20,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'rating',
                            style: AppTextStyle.interFont(
                              AppValues.p11,
                              color: AppColors.hex8F959E,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: AppValues.p7),

                  // Date row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          AppSvg.reviewDateTiem,
                          const SizedBox(width: AppValues.p5),
                          Text(
                            date,
                            style: AppTextStyle.interFont(
                              AppValues.p11,
                              color: AppColors.hex8F959E,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: List.generate(
                          5,
                          (index) => Icon(
                            index < rating.floor()
                                ? Icons.star
                                : Icons.star_border,
                            color: Colors.orange,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppValues.p13),

        // Review text
        Text(
          review,
          style: AppTextStyle.interFont(
            AppValues.p15,
            color: AppColors.hex696969,
          ),
          maxLines: null, // No limit
          overflow: TextOverflow.visible, // Show full text
          softWrap: true, // Allow wrapping
        ),

        Container(
          padding: EdgeInsets.symmetric(vertical: AppValues.p10),
          child: Container(
            color: AppColors.neutralGrey200,
            height: 0.5,
          ),
        ),
      ],
    );
  }
}
