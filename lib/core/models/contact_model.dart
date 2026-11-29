import 'package:flutter/material.dart';

class ContactModel {
  final String initials;
  final String name;
  final Color avatarColor;

  const ContactModel({
    required this.initials,
    required this.name,
    required this.avatarColor,
  });
}
