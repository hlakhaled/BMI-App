import 'package:flutter/material.dart';

class MetricStepperCardModel {
  const MetricStepperCardModel({
    required this.label,
    required this.value,
    required this.onMinus,
    required this.onPlus,
  });

  final String label;
  final int value;
  final VoidCallback onMinus;
  final VoidCallback onPlus;
}
