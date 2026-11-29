import 'package:flutter/material.dart';

class DebitCardModel {
  final String label;
  final String balance;
  final String holderName;
  final String maskedNumber;
  final Color backgroundColor;

  const DebitCardModel({
    required this.label,
    required this.balance,
    required this.holderName,
    required this.maskedNumber,
    required this.backgroundColor,
  });
}
