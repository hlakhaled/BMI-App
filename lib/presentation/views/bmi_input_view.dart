import 'package:bmi_app/core/utils/constants/app_colors.dart';
import 'package:bmi_app/data/models/bmi_input_content_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../manager/bloc/bmi_input_bloc.dart';
import '../manager/bloc/bmi_input_event.dart';
import '../manager/bloc/bmi_input_state.dart';
import 'widgets/widgets.dart';
import 'bmi_result_view.dart';

class BmiInputView extends StatelessWidget {
  const BmiInputView({super.key});

  void _openResult(BuildContext context, BmiInputState state) {
    if (state.result == null) {
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BmiResultView(model: state.result!),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BmiInputBloc(),
      child: BlocConsumer<BmiInputBloc, BmiInputState>(
        listener: (context, state) {
          if (state.result != null) {
            _openResult(context, state);
            context.read<BmiInputBloc>().add(const BmiResultConsumed());
          }
        },
        builder: (context, state) {
          final bloc = context.read<BmiInputBloc>();
          return Scaffold(
            backgroundColor: AppColors.pageBackground,
            body: SafeArea(
              child: BmiInputContent(
                model: BmiInputContentModel(
                  input: state.input,
                  onAgeMinus: () => bloc.add(const BmiAgeDecremented()),
                  onAgePlus: () => bloc.add(const BmiAgeIncremented()),
                  onWeightMinus: () => bloc.add(const BmiWeightDecremented()),
                  onWeightPlus: () => bloc.add(const BmiWeightIncremented()),
                  onHeightChanged: (value) => bloc.add(BmiHeightChanged(value)),
                  onGenderChanged: (gender) =>
                      bloc.add(BmiGenderChanged(gender)),
                  onCalculate: () => bloc.add(const BmiCalculateRequested()),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
