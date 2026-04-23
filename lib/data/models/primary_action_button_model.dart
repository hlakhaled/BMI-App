import 'package:flutter/material.dart';

class PrimaryActionButtonModel {
  const PrimaryActionButtonModel({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;
}
