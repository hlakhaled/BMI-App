import 'package:flutter/material.dart';

import 'bmi_input_model.dart';
import '../../presentation/views/widgets/gender.dart';

class BmiInputContentModel {
  const BmiInputContentModel({
    required this.input,
    required this.onAgeMinus,
    required this.onAgePlus,
    required this.onWeightMinus,
    required this.onWeightPlus,
    required this.onHeightChanged,
    required this.onGenderChanged,
    required this.onCalculate,
  });

  final BmiInputModel input;
  final VoidCallback onAgeMinus;
  final VoidCallback onAgePlus;
  final VoidCallback onWeightMinus;
  final VoidCallback onWeightPlus;
  final ValueChanged<double> onHeightChanged;
  final ValueChanged<Gender> onGenderChanged;
  final VoidCallback onCalculate;
}
