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

class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({super.key});

  @override
  State<SendMoneyScreen> createState()=> _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen> {
  static const _keys = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '.', '0', '⌫'];
  var _sendSuccess = false;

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
            child: _ScaleOnPress(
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
    final amountText = '${StringConst.currencySymbol}${provider.integerPart}.${provider.decimalPart}';
    return Center(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 170),
        transitionBuilder: (child, animation)=> FadeTransition(opacity: animation, child: ScaleTransition(scale: Tween(begin: .98, end: 1.0).animate(animation), child: child,),),
        child: Text.rich(
          key: ValueKey(amountText),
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
                child: _ScaleOnPress(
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
            ),
            Expanded(
              flex: 4,
              child: _ScaleOnPress(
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
        return _KeypadPressTile(
          onTap: ()=> provider.onKeyTap(key),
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
      child: _ScaleOnPress(
        onTap: _handleSendTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.textPrimary,
            borderRadius: .circular(NumberConstant.sendButtonRadius),
          ),
          child: Padding(
            padding: .symmetric(vertical: NumberConstant.sendButtonVerticalPadding),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                transitionBuilder: (child, animation)=> FadeTransition(opacity: animation, child: ScaleTransition(scale: Tween(begin: .95, end: 1.0).animate(animation), child: child,),),
                child: _sendSuccess
                    ? const Icon(Icons.check, color: AppColors.whiteColor, key: ValueKey('send_icon'),)
                    : Text(StringConst.sendMoney, key: const ValueKey('send_text'), style: AppTextStyles.primaryButton,),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleSendTap() async {
    if (_sendSuccess) return;
    setState(()=> _sendSuccess = true);
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(()=> _sendSuccess = false);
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

class _KeypadPressTile extends StatefulWidget {
  const _KeypadPressTile({required this.child, required this.onTap});

  final Widget child;
  final VoidCallback onTap;

  @override
  State<_KeypadPressTile> createState()=> _KeypadPressTileState();
}

class _KeypadPressTileState extends State<_KeypadPressTile> {
  var _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_)=> setState(()=> _pressed = true),
      onTapUp: (_)=> setState(()=> _pressed = false),
      onTapCancel: ()=> setState(()=> _pressed = false),
      behavior: .opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        color: _pressed ? AppColors.actionGrey : Colors.transparent,
        child: AnimatedScale(
          scale: _pressed ? .95 : 1,
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeOutCubic,
          child: widget.child,
        ),
      ),
    );
  }
}
