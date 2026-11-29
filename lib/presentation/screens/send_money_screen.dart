import 'package:fintech_app_ui/constants/number_constant.dart';
import 'package:fintech_app_ui/constants/string_const.dart';
import 'package:fintech_app_ui/core/app_colors.dart';
import 'package:fintech_app_ui/core/app_textstyles.dart';
import 'package:fintech_app_ui/core/asset_res.dart';
import 'package:fintech_app_ui/presentation/providers/send_money_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SendMoneyScreen extends StatelessWidget {
  const SendMoneyScreen({super.key});

  static const _keys = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '.', '0', '⌫'];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SendMoneyProvider>();
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: Column(
                children: [
                  Expanded(flex: NumberConstant.amountFlex, child: _buildAmount(provider),),
                  _buildSelectors(provider),
                  Expanded(flex: NumberConstant.keypadFlex, child: _buildKeypad(provider),),
                  _buildSendButton(),
                ],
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
          Expanded(child: Text(StringConst.sendMoney, style: AppTextStyles.screenTitle, textAlign: .center,),),
          DecoratedBox(
            decoration: BoxDecoration(border: Border(left: BorderSide(color: AppColors.borderColor, width: NumberConstant.borderWidth))),
            child: Padding(
              padding: .symmetric(horizontal: NumberConstant.headerIconHorizontalPadding, vertical: NumberConstant.headerVerticalPadding),
              child: SvgPicture.asset(AssetRes.icMore,),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmount(SendMoneyProvider provider) {
    return Center(
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: '${StringConst.currencySymbol}${provider.integerPart}', style: AppTextStyles.sendAmount,),
            TextSpan(
              text: '.${provider.decimalPart}',
              style: provider.hasCustomDecimal ? AppTextStyles.sendAmount : AppTextStyles.sendAmountDecimal,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectors(SendMoneyProvider provider) {
    final contact = provider.contact;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: .symmetric(vertical: BorderSide(color: AppColors.selectorBorder, width: NumberConstant.borderWidth)),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: DecoratedBox(
                decoration: BoxDecoration(border: Border(right: BorderSide(color: AppColors.selectorBorder, width: NumberConstant.borderWidth))),
                child: Padding(
                  padding: .symmetric(horizontal: NumberConstant.selectorHorizontalPadding, vertical: NumberConstant.headerVerticalPadding),
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(provider.selectedCardNumber, style: AppTextStyles.selectorLabel,),
                      SvgPicture.asset(AssetRes.icChevronDown,),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Padding(
                padding: .symmetric(horizontal: NumberConstant.selectorHorizontalPadding, vertical: NumberConstant.headerVerticalPadding),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  spacing: 8,
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(color: contact.avatarColor, shape: .circle,),
                      child: Padding(
                        padding: .all(NumberConstant.contactAvatarPadding),
                        child: Text(contact.initials, style: AppTextStyles.contactInitials,),
                      ),
                    ),
                    Expanded(child: Text(contact.name, style: AppTextStyles.selectorLabel, textAlign: .center, overflow: .ellipsis,),),
                    SvgPicture.asset(AssetRes.icChevronDown,),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeypad(SendMoneyProvider provider) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _keys.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
      itemBuilder: (_, index) {
        final key = _keys[index];
        final isLastCol = index % 3 == 2;
        final isLastRow = index >= 9;
        return GestureDetector(
          onTap: ()=> provider.onKeyTap(key),
          behavior: .opaque,
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border(
                right: isLastCol ? BorderSide.none : BorderSide(color: AppColors.selectorBorder, width: NumberConstant.borderWidth),
                bottom: isLastRow ? BorderSide.none : BorderSide(color: AppColors.selectorBorder, width: NumberConstant.borderWidth),
              ),
            ),
            child: Center(
              child: Text(key == '⌫' ? StringConst.keypadDelete : key, style: key == '⌫' ? AppTextStyles.keypadDelete : AppTextStyles.keypadDigit,),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSendButton() {
    return Padding(
      padding: .fromLTRB(NumberConstant.sendButtonHorizontalPadding, NumberConstant.sendButtonVerticalPadding, NumberConstant.sendButtonHorizontalPadding, NumberConstant.sendButtonBottomPadding),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.textPrimary,
          borderRadius: .circular(NumberConstant.sendButtonRadius),
        ),
        child: Padding(
          padding: .symmetric(vertical: NumberConstant.sendButtonVerticalPadding),
          child: Center(child: Text(StringConst.sendMoney, style: AppTextStyles.primaryButton,),),
        ),
      ),
    );
  }
}
