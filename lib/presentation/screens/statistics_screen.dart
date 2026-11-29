import 'package:fintech_app_ui/constants/number_constant.dart';
import 'package:fintech_app_ui/constants/string_const.dart';
import 'package:fintech_app_ui/core/app_colors.dart';
import 'package:fintech_app_ui/core/app_textstyles.dart';
import 'package:fintech_app_ui/core/asset_res.dart';
import 'package:fintech_app_ui/core/models/category_spend_model.dart';
import 'package:fintech_app_ui/core/models/statistics_filter_model.dart';
import 'package:fintech_app_ui/presentation/providers/statistics_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StatisticsProvider>();
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: Padding(
                padding: .fromLTRB(NumberConstant.horizontalPadding, NumberConstant.bodyTopPadding, NumberConstant.horizontalPadding, 0),
                child: Column(
                  spacing: NumberConstant.sectionSpacing,
                  crossAxisAlignment: .start,
                  children: [
                    _buildFilters(provider.filters),
                    _buildTotalChart(provider.monthlyTotal),
                    Text(StringConst.categories, style: AppTextStyles.sectionTitle,),
                    Expanded(child: _buildCategories(provider.categories),),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: .symmetric(vertical: BorderSide(color: AppColors.headerBorder, width: NumberConstant.borderWidth)),
      ),
      child: Row(
        children: [
          DecoratedBox(
            decoration: BoxDecoration(border: Border(right: BorderSide(color: AppColors.borderColor, width: NumberConstant.borderWidth))),
            child: GestureDetector(
              onTap: ()=> context.pop(),
              child: Padding(
                padding: .symmetric(horizontal: NumberConstant.headerIconHorizontalPadding, vertical: NumberConstant.headerVerticalPadding),
                child: SvgPicture.asset(AssetRes.icBack,),
              ),
            ),
          ),
          Expanded(child: Text(StringConst.monthlyStatistic, style: AppTextStyles.screenTitle, textAlign: .center,),),
          DecoratedBox(
            decoration: BoxDecoration(border: Border(left: BorderSide(color: AppColors.borderColor, width: NumberConstant.borderWidth))),
            child: Stack(
              clipBehavior: .none,
              children: [
                Padding(
                  padding: .symmetric(horizontal: NumberConstant.headerIconHorizontalPadding, vertical: NumberConstant.headerVerticalPadding),
                  child: SvgPicture.asset(AssetRes.icCalendar,),
                ),
                Positioned(
                  top: 15,
                  right: 14,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.badgeRed,
                      borderRadius: .circular(NumberConstant.calendarDotSize / 2),
                    ),
                    child: const Padding(padding: .all(NumberConstant.calendarDotSize / 2), child: SizedBox.shrink(),),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters(List<StatisticsFilterModel> filters) {
    return SingleChildScrollView(
      scrollDirection: .horizontal,
      child: Row(
        spacing: NumberConstant.filterChipGap,
        children: [
          for (final filter in filters) _buildFilterChip(filter),
        ],
      ),
    );
  }

  Widget _buildFilterChip(StatisticsFilterModel filter) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: filter.isActive ? AppColors.filterActive : AppColors.actionGrey,
        borderRadius: .circular(NumberConstant.filterChipRadius),
      ),
      child: Padding(
        padding: .symmetric(horizontal: NumberConstant.filterChipPaddingH, vertical: NumberConstant.filterChipPaddingV),
        child: Row(
          spacing: NumberConstant.filterChipIconGap,
          children: [
            Text(filter.label, style: AppTextStyles.filterChip,),
            SvgPicture.asset(AssetRes.icChevronDown,),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalChart(String total) {
    return Center(
      child: AspectRatio(
        aspectRatio: 1,
        child: FractionallySizedBox(
          widthFactor: 0.55,
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: .circle,
              border: .all(color: AppColors.chartRing, width: NumberConstant.chartRingPadding),
            ),
            child: Center(child: Text(total, style: AppTextStyles.statisticsTotal,),),
          ),
        ),
      ),
    );
  }

  Widget _buildCategories(List<CategorySpendModel> categories) {
    return ListView.separated(
      padding: .only(bottom: NumberConstant.horizontalPadding),
      itemCount: categories.length,
      separatorBuilder: (_, _)=> const SizedBox(height: NumberConstant.categoryRowGap),
      itemBuilder: (_, index)=> _buildCategoryRow(categories[index]),
    );
  }

  Widget _buildCategoryRow(CategorySpendModel category) {
    return Row(
      spacing: NumberConstant.categoryContentGap,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: category.backgroundColor,
            borderRadius: .circular(NumberConstant.categoryIconRadius),
          ),
          child: Padding(
            padding: .all(NumberConstant.categoryIconPadding),
            child: SvgPicture.asset(category.icon,),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(category.name, style: AppTextStyles.transactionTitle,),
              Text(category.transactionCount, style: AppTextStyles.transactionDate,),
            ],
          ),
        ),
        Text(category.amount, style: AppTextStyles.transactionAmount,),
      ],
    );
  }
}
