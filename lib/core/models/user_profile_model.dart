import 'package:flutter/material.dart';

class UserProfileModel {
  final String initials;
  final String name;
  final Color avatarColor;
  final int unreadCount;
  final String totalBalance;

  const UserProfileModel({
    required this.initials,
    required this.name,
    required this.avatarColor,
    required this.unreadCount,
    required this.totalBalance,
  });
}
