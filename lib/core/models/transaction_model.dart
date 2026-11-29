import 'package:flutter/material.dart';

enum TransactionAvatarType { glyph, initials, label }

class TransactionModel {
  final String title;
  final String date;
  final String amount;
  final bool isIncome;
  final String avatarText;
  final Color avatarColor;
  final Color? avatarSecondaryColor;
  final TransactionAvatarType avatarType;

  const TransactionModel({
    required this.title,
    required this.date,
    required this.amount,
    required this.isIncome,
    required this.avatarText,
    required this.avatarColor,
    this.avatarSecondaryColor,
    required this.avatarType,
  });
}
