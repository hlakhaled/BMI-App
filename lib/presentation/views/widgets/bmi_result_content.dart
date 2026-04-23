import 'package:bmi_app/data/models/bmi_result_content_model.dart'
    show BmiResultContentModel;
import 'package:bmi_app/data/models/measurement_card_model.dart';
import 'package:bmi_app/data/models/primary_action_button_model.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/constants/app_colors.dart';
import 'intro_block.dart';
import 'measurement_card.dart';
import 'primary_action_button.dart';

class BmiResultContent extends StatelessWidget {
  const BmiResultContent({super.key, required this.model});

  final BmiResultContentModel model;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),
          const IntroBlock(title: 'Body Mass Index'),
          const SizedBox(height: 28),
          MeasurementCard(
            model: MeasurementCardModel(
              label: 'BMI Results',
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        model.whole,
                        style: Theme.of(context).textTheme.displayLarge
                            ?.copyWith(fontSize: 92, color: AppColors.primary),
                      ),
                      Transform.translate(
                        offset: const Offset(2, -10),
                        child: Text(
                          '.${model.fraction}',
                          style: const TextStyle(
                            fontSize: 34,
                            height: 1,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    model.category,
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(letterSpacing: 0.6),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    model.supportingLine,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.text,
                      height: 1.45,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    model.description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.text,
                      height: 1.55,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 26),
          PrimaryActionButton(
            model: PrimaryActionButtonModel(
              label: 'Save the results',
              onPressed: model.onSave,
            ),
          ),
        ],
      ),
    );
  }
}
