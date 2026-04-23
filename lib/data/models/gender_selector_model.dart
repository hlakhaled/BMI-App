import 'package:flutter/material.dart';

import '../../presentation/views/widgets/gender.dart';

class GenderSelectorModel {
  const GenderSelectorModel({
    required this.selected,
    required this.onChanged,
  });

  final Gender selected;
  final ValueChanged<Gender> onChanged;
}
