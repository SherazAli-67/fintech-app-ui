import 'package:fintech_app_ui/core/app_colors.dart';
import 'package:flutter/material.dart';

class AppTextStyles {
  static const _fontFamily = 'SpaceGrotesk';

  static const userName = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 16, height: 1.5, color: AppColors.textPrimary);
  static const avatarInitials = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 10, height: 1.5, color: AppColors.textPrimary);
  static const badgeCount = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 9, height: 1.0, color: AppColors.whiteColor);
  static const balanceLabel = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 14, height: 1.5, color: AppColors.textPrimary);
  static const balanceAmount = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 35, height: 1.0, letterSpacing: -1.76, color: AppColors.textPrimary);
  static const cardLabel = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 13, height: 1.5, color: AppColors.textPrimary);
  static const cardCurrency = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 22, height: 1.5, letterSpacing: -1.5, color: AppColors.textMuted);
  static const cardAmount = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 30, height: 1.5, letterSpacing: -1.5, color: AppColors.textPrimary);
  static const sectionTitle = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 24, height: 1.5, letterSpacing: -0.53, color: AppColors.textPrimary);
  static const transactionTitle = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 16, height: 1.5, color: AppColors.textPrimary);
  static const transactionArrowOut = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 20, height: 1.5, color: AppColors.textSecondary);
  static const transactionArrowIn = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 20, height: 1.5, color: AppColors.incomeGreen);
  static const transactionDate = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 13, height: 1.5, color: AppColors.textSecondary);
  static const transactionAmount = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 16, height: 1.5, color: AppColors.textPrimary);
  static const transactionAmountIncome = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 16, height: 1.5, color: AppColors.incomeGreen);
  static const merchantGlyph = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 18, color: AppColors.whiteColor);
  static const merchantInitials = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 10, color: AppColors.whiteColor);
  static const merchantLabel = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 8, color: AppColors.whiteColor);
  static const screenTitle = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 16, height: 1.5, color: AppColors.textPrimary);
  static const sendAmount = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 58, height: 1.0, letterSpacing: -3.5, color: AppColors.textPrimary);
  static const sendAmountDecimal = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 58, height: 1.0, letterSpacing: -3.5, color: AppColors.amountDecimal);
  static const selectorLabel = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 13, height: 1.5, color: AppColors.textPrimary);
  static const contactInitials = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 8, height: 1.5, color: AppColors.textPrimary);
  static const keypadDigit = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 31, height: 1.0, color: AppColors.textPrimary);
  static const keypadDelete = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 22, height: 1.0, color: AppColors.textPrimary);
  static const primaryButton = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 13, height: 1.5, color: AppColors.whiteColor);
  static const filterChip = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 13, height: 1.5, color: AppColors.textPrimary);
  static const statisticsTotal = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 32, height: 1.5, letterSpacing: -1.06, color: AppColors.textPrimary);
}
