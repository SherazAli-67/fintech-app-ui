import 'package:flutter/material.dart';

class CategorySpendModel {
  final String name;
  final String transactionCount;
  final String amount;
  final String icon;
  final Color backgroundColor;

  const CategorySpendModel({
    required this.name,
    required this.transactionCount,
    required this.amount,
    required this.icon,
    required this.backgroundColor,
  });
}
