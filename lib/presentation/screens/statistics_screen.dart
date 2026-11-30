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

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState()=> _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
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
                    _AnimatedEntrance(delayMs: 40, child: _buildFilters(provider.filters),),
                    _AnimatedEntrance(delayMs: 100, child: _buildTotalChart(provider.monthlyTotal),),
                    _AnimatedEntrance(delayMs: 150, child: Text(StringConst.categories, style: AppTextStyles.sectionTitle,),),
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
            child: _ScaleOnPress(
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
                  child: _PulsingCalendarDot(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.badgeRed,
                        borderRadius: .circular(NumberConstant.calendarDotSize / 2),
                      ),
                      child: const Padding(padding: .all(NumberConstant.calendarDotSize / 2), child: SizedBox.shrink(),),
                    ),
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
    return _ScaleOnPress(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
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
      ),
    );
  }

  Widget _buildTotalChart(String total) {
    final totalValue = _toCurrencyValue(total);
    return Center(
      child: AspectRatio(
        aspectRatio: 1.4,
        child: _AnimatedRingChart(total: total, totalValue: totalValue,),
      ),
    );
  }

  Widget _buildCategories(List<CategorySpendModel> categories) {
    return ListView.separated(
      padding: .only(bottom: NumberConstant.horizontalPadding),
      itemCount: categories.length,
      separatorBuilder: (_, _)=> const SizedBox(height: NumberConstant.categoryRowGap),
      itemBuilder: (_, index)=> _AnimatedEntrance(delayMs: 190 + (index * 45), child: _buildCategoryRow(categories[index]),),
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

  double _toCurrencyValue(String value) {
    final normalized = value.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(normalized) ?? 0;
  }
}

class _AnimatedRingChart extends StatefulWidget {
  const _AnimatedRingChart({required this.total, required this.totalValue});

  final String total;
  final double totalValue;

  @override
  State<_AnimatedRingChart> createState()=> _AnimatedRingChartState();
}

class _AnimatedRingChartState extends State<_AnimatedRingChart> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _progress;
  late final Animation<double> _count;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _progress = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _count = Tween(begin: 0.0, end: widget.totalValue).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant _AnimatedRingChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.totalValue == widget.totalValue) return;
    _count = Tween(begin: oldWidget.totalValue, end: widget.totalValue).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, _) {
        final displayValue = widget.totalValue == 0 ? widget.total : '\$${_count.value.toStringAsFixed(2)}';
        return CustomPaint(
          painter: _RingPainter(progress: _progress.value),
          child: Center(child: Text(displayValue, style: AppTextStyles.statisticsTotal,),),
        );
      },
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.shortestSide * .32;
    final center = Offset(size.width / 2, size.height / 2);
    final rect = Rect.fromCircle(center: center, radius: radius);
    final trackPaint = Paint()
      ..color = AppColors.actionGrey
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;
    final activePaint = Paint()
      ..color = AppColors.filterActive
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, 6.28318, false, trackPaint);
    canvas.drawArc(rect, -1.5708, 6.28318 * progress, false, activePaint);
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate)=> oldDelegate.progress != progress;
}

class _AnimatedEntrance extends StatefulWidget {
  const _AnimatedEntrance({required this.child, required this.delayMs});

  final Widget child;
  final int delayMs;

  @override
  State<_AnimatedEntrance> createState()=> _AnimatedEntranceState();
}

class _AnimatedEntranceState extends State<_AnimatedEntrance> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _offset;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 420));
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _offset = Tween(begin: const Offset(0, .06), end: Offset.zero).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    Future.delayed(Duration(milliseconds: widget.delayMs), () {
      if (!mounted) return;
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _opacity, child: SlideTransition(position: _offset, child: widget.child,),);
  }
}

class _ScaleOnPress extends StatefulWidget {
  const _ScaleOnPress({required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  State<_ScaleOnPress> createState()=> _ScaleOnPressState();
}

class _ScaleOnPressState extends State<_ScaleOnPress> {
  var _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_)=> setState(()=> _pressed = true),
      onTapUp: (_)=> setState(()=> _pressed = false),
      onTapCancel: ()=> setState(()=> _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? .95 : 1,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

class _PulsingCalendarDot extends StatefulWidget {
  const _PulsingCalendarDot({required this.child});

  final Widget child;

  @override
  State<_PulsingCalendarDot> createState()=> _PulsingCalendarDotState();
}

class _PulsingCalendarDotState extends State<_PulsingCalendarDot> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 850));
    _scale = Tween(begin: 1.0, end: 1.18).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(scale: _scale, child: widget.child,);
  }
}
