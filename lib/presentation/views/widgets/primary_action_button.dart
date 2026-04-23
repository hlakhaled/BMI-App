import 'package:bmi_app/data/models/primary_action_button_model.dart';
import 'package:flutter/material.dart';


import '../../../core/utils/constants/app_styles.dart';

class PrimaryActionButton extends StatelessWidget {
  const PrimaryActionButton({super.key, required this.model});

  final PrimaryActionButtonModel model;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ElevatedButton(
        onPressed: model.onPressed,
        style: AppStyles.primaryButtonStyle(),
        child: Text(model.label),
      ),
    );
  }
}
