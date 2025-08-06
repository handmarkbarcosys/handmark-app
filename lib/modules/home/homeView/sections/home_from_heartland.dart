import 'package:flutter/material.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

class HomeFromHeartland extends StatelessWidget {
  const HomeFromHeartland({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final states = [
      {'label': 'Gujarat'},
      {'label': 'Maharashtra'},
      {'label': 'Uttar Pradesh'},
      {'label': 'Haryana'},
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
              horizontal: AppValues.p24, vertical: AppValues.p8),
          child: SizedBox(
              height: AppValues.p30,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('From the Heartland',
                      style: AppTextStyle.interFont(
                        AppValues.f16,
                        color: AppColors.primaryThemeColor,
                        fontWeight: FontWeight.w600,
                      )),
                  TextButton(
                      onPressed: () {},
                      child: Text(
                        'View All',
                        style: AppTextStyle.interFont(
                          AppValues.f12,
                          color: AppColors.primaryThemeColor,
                        ),
                      )),
                ],
              )),
        ),
        SizedBox(
          height: 100,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
            // padding: EdgeInsets.only(
            // left: AppValues.p24, top: AppValues.p10, right: AppValues.p24),
            itemCount: states.length,
            separatorBuilder: (_, __) => SizedBox(width: AppValues.p8),
            itemBuilder: (context, index) {
              final state = states[index];
              return Column(
                children: [
                  Container(
                    height: AppValues.p80,
                    width: AppValues.p80,
                    decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius:
                            BorderRadius.all(Radius.circular(AppValues.r8))),
                  ),
                  // CircleAvatar(
                  //   backgroundColor: Colors.brown[100],
                  //   child: Icon(Icons.map, color: Colors.brown),
                  // ),
                  // SizedBox(height: AppValues.p4),
                  Text(state['label'] as String,
                      style: AppTextStyle.interFont(
                        AppValues.f10,
                        color: AppColors.primaryThemeColor,
                      )),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
