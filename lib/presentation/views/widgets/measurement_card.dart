import 'package:bmi_app/data/models/measurement_card_model.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/constants/app_styles.dart';

class MeasurementCard extends StatelessWidget {
  const MeasurementCard({super.key, required this.model});

  final MeasurementCardModel model;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: AppStyles.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            model.label,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontSize: 18),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          model.child,
        ],
      ),
    );
  }
}
