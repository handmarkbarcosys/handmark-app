import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

class HomeApparelExclusive extends StatelessWidget {
  HomeApparelExclusive({Key? key}) : super(key: key);
  final RxInt selectedIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    final apperalExclusive = [
      {'label': 'Fabric'},
      {'label': 'Men'},
      {'label': 'Women'},
      {'label': 'Kids'},
    ];

    final fabrics = [
      {'label': 'Cotton Fabric'},
      {'label': 'Silk Fabric'},
      {'label': 'Printed Fabric'},
      {'label': 'Plain Fabric'},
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
                  Text('Apperal Exclusive',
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
        Container(
          height: AppValues.p25,
          margin: EdgeInsets.only(
              top: AppValues.p2, left: AppValues.p24, bottom: AppValues.p15),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            // padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: apperalExclusive.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              // final isSelected = selectedIndex.value == index;
              return Obx(() => GestureDetector(
                    onTap: () => selectCategory(index),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppValues.p14, vertical: AppValues.p4),
                      decoration: BoxDecoration(
                        color: selectedIndex.value == index
                            ? AppColors.primaryThemeColor
                            : Colors.white,
                        borderRadius: BorderRadius.circular(AppValues.r4),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Text(
                        apperalExclusive[index]["label"] as String,
                        style: AppTextStyle.interFont(AppValues.f10,
                            fontWeight: FontWeight.w500,
                            color: selectedIndex.value == index
                                ? AppColors.whiteColor
                                : AppColors.primaryThemeColor),
                      ),
                    ),
                  ));
            },
          ),
        ),
        SizedBox(
          height: 100,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
            // padding: EdgeInsets.only(
            // left: AppValues.p24, top: AppValues.p10, right: AppValues.p24),
            itemCount: fabrics.length,
            separatorBuilder: (_, __) => SizedBox(width: AppValues.p8),
            itemBuilder: (context, index) {
              final state = fabrics[index];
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

  void selectCategory(int index) {
    selectedIndex.value = index;
  }
}
