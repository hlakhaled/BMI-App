import 'package:bmi_app/core/utils/constants/app_colors.dart';
import 'package:bmi_app/data/models/bmi_input_content_model.dart';
import 'package:bmi_app/data/models/gender_selector_model.dart';

import 'package:bmi_app/data/models/measurement_card_model.dart';
import 'package:bmi_app/data/models/metric_stepper_card_model.dart';
import 'package:bmi_app/data/models/primary_action_button_model.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/constants/app_styles.dart';
import 'gender_selector.dart';
import 'intro_block.dart';
import 'measurement_card.dart';
import 'metric_stepper_card.dart';
import 'primary_action_button.dart';

class BmiInputContent extends StatelessWidget {
  const BmiInputContent({super.key, required this.model});

  final BmiInputContentModel model;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),
          const IntroBlock(title: 'BMI Calculator'),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: MetricStepperCard(
                  model: MetricStepperCardModel(
                    label: 'Age',
                    value: model.input.age,
                    onMinus: model.onAgeMinus,
                    onPlus: model.onAgePlus,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: MetricStepperCard(
                  model: MetricStepperCardModel(
                    label: 'Weight (KG)',
                    value: model.input.weight,
                    onMinus: model.onWeightMinus,
                    onPlus: model.onWeightPlus,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          MeasurementCard(
            model: MeasurementCardModel(
              label: 'Height (CM)',
              child: Column(
                children: [
                  Text(
                    model.input.height.round().toString(),
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Slider(
                    value: model.input.height,
                    min: 50,
                    max: 300,
                    onChanged: model.onHeightChanged,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('50 cm', style: AppStyles.smallLabel),
                      Text('300cm', style: AppStyles.smallLabel),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          MeasurementCard(
            model: MeasurementCardModel(
              label: 'Gender',
              child: GenderSelector(
                model: GenderSelectorModel(
                  selected: model.input.gender,
                  onChanged: model.onGenderChanged,
                ),
              ),
            ),
          ),
          const SizedBox(height: 26),
          PrimaryActionButton(
            model: PrimaryActionButtonModel(
              label: 'Calculate BMI',
              onPressed: model.onCalculate,
            ),
          ),
        ],
      ),
    );
  }
}
