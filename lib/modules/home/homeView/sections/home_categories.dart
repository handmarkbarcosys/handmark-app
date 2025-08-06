import 'package:flutter/material.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'icon': Icons.male, 'label': 'Mens'},
      {'icon': Icons.female, 'label': 'Womens'},
      {'icon': Icons.child_care, 'label': 'Kids'},
      {'icon': Icons.home, 'label': 'Home Decor'},
      {'icon': Icons.volunteer_activism, 'label': 'NGO'},
    ];
    return SizedBox(
      height: 94,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.only(
          left: AppValues.p24,
          top: AppValues.p11,
          right: AppValues.p24,
        ),
        itemCount: categories.length,
        separatorBuilder: (_, __) => SizedBox(width: AppValues.p16),
        itemBuilder: (context, index) {
          final cat = categories[index];
          return Column(
            children: [
              Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius:
                        BorderRadius.all(Radius.circular(AppValues.r8))),
              ),
              // CircleAvatar(
              //   backgroundColor: Colors.brown[100],
              //   child: Icon(cat['icon'] as IconData, color: Colors.brown),
              // ),
              // SizedBox(height: 4),
              Text(cat['label'] as String,
                  style:
                      AppTextStyle.interFont(10, color: AppColors.hex2B1F1F)),
            ],
          );
        },
      ),
    );
  }
}
