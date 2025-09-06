import 'package:flutter/material.dart';
import '../../../../helpers/app_text_style.dart';
import '../../../../helpers/helper.dart';
import '../../../../models/search_filter.dart';

class FilterChipWidget extends StatelessWidget {
  final SearchFilter filter;
  final VoidCallback onRemove;

  const FilterChipWidget({
    Key? key,
    required this.filter,
    required this.onRemove,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: AppValues.p8),
      padding: EdgeInsets.symmetric(
        horizontal: AppValues.p12,
        vertical: AppValues.p6,
      ),
      decoration: BoxDecoration(
        color: AppColors.primaryThemeColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppValues.r20),
        border: Border.all(
          color: AppColors.primaryThemeColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            filter.displayName,
            style: AppTextStyle.interFont(
              AppValues.f12,
              color: AppColors.primaryThemeColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(width: AppValues.p6),
          GestureDetector(
            onTap: onRemove,
            child: Container(
              padding: EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: AppColors.primaryThemeColor,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.close,
                size: AppValues.f12,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FilterChipsRow extends StatelessWidget {
  final List<SearchFilter> filters;
  final Function(SearchFilter) onRemoveFilter;
  final VoidCallback? onClearAll;

  const FilterChipsRow({
    Key? key,
    required this.filters,
    required this.onRemoveFilter,
    this.onClearAll,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (filters.isEmpty) {
      return SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppValues.p16,
        vertical: AppValues.p12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.shade200,
            width: 1,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Active Filters',
                style: AppTextStyle.interFont(
                  AppValues.f14,
                  color: AppColors.textPrimaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (filters.length > 1 && onClearAll != null)
                GestureDetector(
                  onTap: onClearAll,
                  child: Text(
                    'Clear All',
                    style: AppTextStyle.interFont(
                      AppValues.f12,
                      color: AppColors.primaryThemeColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: AppValues.p8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: filters
                  .map((filter) => FilterChipWidget(
                        filter: filter,
                        onRemove: () => onRemoveFilter(filter),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
