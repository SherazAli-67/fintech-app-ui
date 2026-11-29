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

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
                    _buildBalanceSection(context, provider),
                    _buildDebitCards(context, provider),
                    Text(StringConst.transactions, style: AppTextStyles.sectionTitle,),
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
                    decoration: BoxDecoration(color: profile.avatarColor, shape: .circle,),
                    child: Padding(
                      padding: .all(NumberConstant.avatarPadding),
                      child: Text(profile.initials, style: AppTextStyles.avatarInitials,),
                    ),
                  ),
                  Text(profile.name, style: AppTextStyles.userName,),
                ],
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(border: Border(left: BorderSide(color: AppColors.borderColor, width: NumberConstant.borderWidth))),
            child: GestureDetector(
              onTap: ()=> context.push(NamedRoutes.statistics.routeName),
              child: Padding(
                padding: .symmetric(horizontal: NumberConstant.headerIconHorizontalPadding, vertical: NumberConstant.headerVerticalPadding),
                child: SvgPicture.asset(AssetRes.icCard,),
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(border: Border(left: BorderSide(color: AppColors.borderColor, width: NumberConstant.borderWidth))),
            child: Stack(
              clipBehavior: .none,
              children: [
                Padding(
                  padding: .symmetric(horizontal: NumberConstant.headerIconHorizontalPadding, vertical: NumberConstant.headerVerticalPadding),
                  child: SvgPicture.asset(AssetRes.icNotification,),
                ),
                if (provider.unreadCount > 0)
                  Positioned(
                    top: 11,
                    right: 14,
                    child: DecoratedBox(
                      decoration: BoxDecoration(color: AppColors.badgeRed, shape: .circle,),
                      child: Padding(
                        padding: .all(NumberConstant.badgePadding),
                        child: Text('${provider.unreadCount}', style: AppTextStyles.badgeCount,),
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

  Widget _buildBalanceSection(BuildContext context, HomeProvider provider) {
    return Row(
      crossAxisAlignment: .end,
      children: [
        Expanded(
          child: Column(
            spacing: 1,
            crossAxisAlignment: .start,
            children: [
              Text(StringConst.totalBalance, style: AppTextStyles.balanceLabel,),
              Text(provider.userProfile.totalBalance, style: AppTextStyles.balanceAmount,),
            ],
          ),
        ),
        Row(
          spacing: NumberConstant.balanceActionsGap,
          children: [
            _buildActionButton(AssetRes.icAdd),
            _buildActionButton(AssetRes.icTransfer, onTap: ()=> context.push(NamedRoutes.sendMoney.routeName),),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton(String icon, {VoidCallback? onTap}) {
    return GestureDetector(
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
        color: card.backgroundColor,
        borderRadius: .circular(NumberConstant.debitCardRadius),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(card.label, style: AppTextStyles.cardLabel,),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(text: '\$', style: AppTextStyles.cardCurrency,),
                TextSpan(text: card.balance, style: AppTextStyles.cardAmount,),
              ],
            ),
          ),
          const Spacer(),
          Column(
            spacing: 4,
            crossAxisAlignment: .start,
            children: [
              Text(card.holderName, style: AppTextStyles.cardLabel,),
              Text(card.maskedNumber, style: AppTextStyles.cardLabel,),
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
      separatorBuilder: (_, _)=> const SizedBox(height: NumberConstant.transactionRowGap),
      itemBuilder: (_, index)=> _buildTransactionRow(provider.transactions[index]),
    );
  }

  Widget _buildTransactionRow(TransactionModel transaction) {
    return Row(
      spacing: NumberConstant.transactionContentGap,
      children: [
        _buildTransactionAvatar(transaction),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                spacing: 4,
                children: [
                  Text(transaction.title, style: AppTextStyles.transactionTitle,),
                  Text(
                    transaction.isIncome ? StringConst.incomingArrow : StringConst.outgoingArrow,
                    style: transaction.isIncome ? AppTextStyles.transactionArrowIn : AppTextStyles.transactionArrowOut,
                  ),
                ],
              ),
              Text(transaction.date, style: AppTextStyles.transactionDate,),
            ],
          ),
        ),
        Text(
          transaction.amount,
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
