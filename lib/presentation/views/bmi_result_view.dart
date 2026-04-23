import 'package:bmi_app/data/models/bmi_result_content_model.dart';
import 'package:bmi_app/data/models/bmi_result_model.dart';
import 'package:flutter/material.dart';

import 'widgets/widgets.dart';

class BmiResultView extends StatelessWidget {
  const BmiResultView({super.key, required this.model});

  final BmiResultModel model;

  @override
  Widget build(BuildContext context) {
    return BmiScreenShell(
      child: BmiResultContent(
        model: BmiResultContentModel(
          whole: model.whole,
          fraction: model.fraction,
          category: model.category,
          supportingLine: model.supportingLine,
          description: model.description,
          onSave: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('BMI results saved locally.')),
            );
          },
        ),
      ),
    );
  }
}
