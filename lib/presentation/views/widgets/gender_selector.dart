import 'package:bmi_app/data/models/gender_selector_model.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/constants/app_colors.dart';
import 'gender.dart';

class GenderSelector extends StatelessWidget {
  const GenderSelector({super.key, required this.model});

  final GenderSelectorModel model;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColors.tint,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: [
          Expanded(
            child: _GenderChoice(
              model: _GenderChoiceModel(
                label: 'Male',
                selected: model.selected == Gender.male,
                onTap: () => model.onChanged(Gender.male),
              ),
            ),
          ),
          Expanded(
            child: _GenderChoice(
              model: _GenderChoiceModel(
                label: 'Female',
                selected: model.selected == Gender.female,
                onTap: () => model.onChanged(Gender.female),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GenderChoice extends StatelessWidget {
  const _GenderChoice({required this.model});

  final _GenderChoiceModel model;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: model.selected ? AppColors.card : Colors.transparent,
        borderRadius: BorderRadius.circular(999),
        boxShadow: model.selected
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: model.onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Text(
              model.label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: model.selected
                    ? AppColors.text
                    : AppColors.text.withValues(alpha: 0.82),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

@immutable
class _GenderChoiceModel {
  const _GenderChoiceModel({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
}
