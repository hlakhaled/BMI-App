import 'package:bmi_app/data/models/metric_stepper_card_model.dart';
import 'package:flutter/material.dart';


import '../../../core/utils/constants/app_colors.dart';
import '../../../core/utils/constants/app_styles.dart';

class MetricStepperCard extends StatelessWidget {
  const MetricStepperCard({super.key, required this.model});

  final MetricStepperCardModel model;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
      decoration: AppStyles.cardDecoration(),
      child: Column(
        children: [
          Text(
            model.label,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontSize: 18),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            model.value.toString(),
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontSize: 56,
              color: AppColors.primary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _RoundIconButton(
                model: _RoundIconButtonModel(
                  icon: Icons.remove,
                  onTap: model.onMinus,
                ),
              ),
              const SizedBox(width: 12),
              _RoundIconButton(
                model: _RoundIconButtonModel(
                  icon: Icons.add,
                  onTap: model.onPlus,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({required this.model});

  final _RoundIconButtonModel model;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.darkButton,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: model.onTap,
        child: SizedBox(
          width: 34,
          height: 34,
          child: Icon(model.icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }
}

@immutable
class _RoundIconButtonModel {
  const _RoundIconButtonModel({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;
}
