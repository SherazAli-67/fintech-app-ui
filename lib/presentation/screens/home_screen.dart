import 'package:fintech_app_ui/constants/number_constant.dart';
import 'package:fintech_app_ui/constants/string_const.dart';
import 'package:fintech_app_ui/core/app_colors.dart';
import 'package:fintech_app_ui/core/app_textstyles.dart';
import 'package:fintech_app_ui/core/asset_res.dart';
import 'package:fintech_app_ui/core/models/debit_card_model.dart';
import 'package:fintech_app_ui/core/models/transaction_model.dart';
import 'package:fintech_app_ui/presentation/providers/home_provider.dart';
import 'package:fintech_app_ui/routing/routing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState()=> _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProvider>();
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, provider),
            Expanded(
              child: Padding(
                padding: .fromLTRB(NumberConstant.horizontalPadding, NumberConstant.bodyTopPadding, NumberConstant.horizontalPadding, 0),
                child: Column(
                  spacing: NumberConstant.sectionSpacing,
                  crossAxisAlignment: .start,
                  children: [
                    _AnimatedEntrance(delayMs: 40, child: _buildBalanceSection(context, provider),),
                    _AnimatedEntrance(delayMs: 100, child: _buildDebitCards(context, provider),),
                    // _AnimatedEntrance(delayMs: 160, child: Text(StringConst.transactions, style: AppTextStyles.sectionTitle,),),
                    Expanded(child: _buildTransactionsList(provider),),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, HomeProvider provider) {
    final profile = provider.userProfile;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: .symmetric(vertical: BorderSide(color: AppColors.headerBorder, width: NumberConstant.borderWidth)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: .symmetric(horizontal: NumberConstant.horizontalPadding, vertical: NumberConstant.headerVerticalPadding),
              child: Row(
                spacing: 11,
                children: [
                  DecoratedBox(
                    //avatarColor
                    decoration: BoxDecoration(color: Colors.transparent, shape: .circle,),
                    child: Padding(
                      padding: .all(NumberConstant.avatarPadding),
                      //profile.initials
                      child: Text('', style: AppTextStyles.avatarInitials,),
                    ),
                  ),
                  //profile.name
                  Text('', style: AppTextStyles.userName,),
                ],
              ),
            ),
          ),
          //DecoratedBox
          Container(
            // decoration: BoxDecoration(border: Border(left: BorderSide(color: AppColors.borderColor, width: NumberConstant.borderWidth))),
            child: GestureDetector(
              onTap: ()=> context.push(NamedRoutes.statistics.routeName),
              child: _ScaleOnPress(
                onTap: ()=> context.push(NamedRoutes.statistics.routeName),
                child: Padding(
                  padding: .symmetric(horizontal: NumberConstant.headerIconHorizontalPadding, vertical: NumberConstant.headerVerticalPadding),
                  // child: SvgPicture.asset(AssetRes.icCard,),
                ),
              ),
            ),
          ),
          //DecoratedBox
          Container(
            // decoration: BoxDecoration(border: Border(left: BorderSide(color: AppColors.borderColor, width: NumberConstant.borderWidth))),
            child: Stack(
              clipBehavior: .none,
              children: [
                Padding(
                  padding: .symmetric(horizontal: NumberConstant.headerIconHorizontalPadding, vertical: NumberConstant.headerVerticalPadding),
                  // child: SvgPicture.asset(AssetRes.icNotification,),
                ),
              /*  if (provider.unreadCount > 0)
                  Positioned(
                    top: 11,
                    right: 14,
                    child: _PulsingBadge(
                      child: DecoratedBox(
                        decoration: BoxDecoration(color: AppColors.badgeRed, shape: .circle,),
                        child: Padding(
                          padding: .all(NumberConstant.badgePadding),
                          child: Text('${provider.unreadCount}', style: AppTextStyles.badgeCount,),
                        ),
                      ),
                    ),
                  ),*/
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceSection(BuildContext context, HomeProvider provider) {
    return Row(
      crossAxisAlignment: .end,
      children: [
        Expanded(
          child: Column(
            spacing: 1,
            crossAxisAlignment: .start,
            children: [
              //totalBalance
              Text('', style: AppTextStyles.balanceLabel,),
              //provider.userProfile.totalBalance
              Text('', style: AppTextStyles.balanceAmount,),
            ],
          ),
        ),
        Row(
          spacing: NumberConstant.balanceActionsGap,
          children: [
            // _buildActionButton(AssetRes.icAdd),
            // _buildActionButton(AssetRes.icTransfer, onTap: ()=> context.push(NamedRoutes.sendMoney.routeName),),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton(String icon, {VoidCallback? onTap}) {
    return _ScaleOnPress(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(color: AppColors.actionGrey, shape: .circle,),
        child: Padding(
          padding: .all(NumberConstant.actionButtonPadding),
          child: SvgPicture.asset(icon,),
        ),
      ),
    );
  }

  Widget _buildDebitCards(BuildContext context, HomeProvider provider) {
    final cardWidth = (MediaQuery.sizeOf(context).width - (NumberConstant.horizontalPadding * 2)) * NumberConstant.debitCardWidthRatio;
    final cardHeight = cardWidth / NumberConstant.debitCardAspectRatio;
    return SizedBox(
      height: cardHeight,
      child: ListView.separated(
        scrollDirection: .horizontal,
        itemCount: provider.debitCards.length,
        separatorBuilder: (_, _)=> const SizedBox(width: NumberConstant.debitCardGap),
        itemBuilder: (_, index)=> _buildDebitCard(provider.debitCards[index], cardWidth, cardHeight),
      ),
    );
  }

  Widget _buildDebitCard(DebitCardModel card, double width, double height) {
    return Container(
      width: width,
      height: height,
      padding: .all(NumberConstant.debitCardPadding),
      decoration: BoxDecoration(
        //card.backgroundColor
        // color: card.backgroundColor,
        borderRadius: .circular(NumberConstant.debitCardRadius),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          //card.label
          Text('', style: AppTextStyles.cardLabel,),
          Text.rich(
            TextSpan(
              children: [
                //\$
                TextSpan(text: '', style: AppTextStyles.cardCurrency,),
                //card.balance
                TextSpan(text: '', style: AppTextStyles.cardAmount,),
              ],
            ),
          ),
          const Spacer(),
          Column(
            spacing: 4,
            crossAxisAlignment: .start,
            children: [
              //card.holderName
              Text('', style: AppTextStyles.cardLabel,),
              //card.maskedNumber
              Text('', style: AppTextStyles.cardLabel,),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionsList(HomeProvider provider) {
    return ListView.separated(
      padding: .only(bottom: NumberConstant.horizontalPadding),
      itemCount: provider.transactions.length,
      separatorBuilder: (_, _)=>  Divider(color: AppColors.borderColor.withValues(alpha: 0.3),),
      itemBuilder: (_, index)=> _AnimatedEntrance(delayMs: 210 + (index * 45), child: _buildTransactionRow(provider.transactions[index]),),
    );
  }

  Widget _buildTransactionRow(TransactionModel transaction) {
    return Row(
      spacing: NumberConstant.transactionContentGap,
      children: [
        // _buildTransactionAvatar(transaction),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                spacing: 4,
                children: [
                  //transaction.title, transactionTitle,
                  Text('', style: AppTextStyles.transactionTitle,),
                  Text(
                    '',
                    // transaction.isIncome ? StringConst.incomingArrow : StringConst.outgoingArrow,
                    style: transaction.isIncome ? AppTextStyles.transactionArrowIn : AppTextStyles.transactionArrowOut,
                  ),
                ],
              ),
              //transaction.date
              Text('', style: AppTextStyles.transactionDate,),
            ],
          ),
        ),
        Text(
          //transaction.amount
          '',
          style: transaction.isIncome ? AppTextStyles.transactionAmountIncome : AppTextStyles.transactionAmount,
        ),
      ],
    );
  }

  Widget _buildTransactionAvatar(TransactionModel transaction) {
    final style = switch (transaction.avatarType) {
      .glyph => AppTextStyles.merchantGlyph,
      .initials => AppTextStyles.merchantInitials,
      .label => AppTextStyles.merchantLabel,
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: .circle,
        gradient: transaction.avatarSecondaryColor == null
            ? null
            : LinearGradient(colors: [transaction.avatarColor, transaction.avatarSecondaryColor!], begin: .topLeft, end: .bottomRight,),
        color: transaction.avatarSecondaryColor == null ? transaction.avatarColor : null,
      ),
      child: Padding(
        padding: .all(NumberConstant.avatarPadding),
        child: Text(transaction.avatarText, style: style,),
      ),
    );
  }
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
        scale: _pressed ? .94 : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

class _PulsingBadge extends StatefulWidget {
  const _PulsingBadge({required this.child});

  final Widget child;

  @override
  State<_PulsingBadge> createState()=> _PulsingBadgeState();
}

class _PulsingBadgeState extends State<_PulsingBadge> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 850));
    _scale = Tween(begin: 1.0, end: 1.14).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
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
