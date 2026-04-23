import 'package:flutter/material.dart';

class BmiResultContentModel {
  const BmiResultContentModel({
    required this.whole,
    required this.fraction,
    required this.category,
    required this.supportingLine,
    required this.description,
    required this.onSave,
  });

  final String whole;
  final String fraction;
  final String category;
  final String supportingLine;
  final String description;
  final VoidCallback onSave;
}
