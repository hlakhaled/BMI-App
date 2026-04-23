import '../../../data/models/bmi_input_model.dart';
import '../../../data/models/bmi_result_model.dart';
import '../../views/widgets/gender.dart';

class BmiInputState {
  const BmiInputState({required this.input, this.result});

  final BmiInputModel input;
  final BmiResultModel? result;

  factory BmiInputState.initial() {
    return const BmiInputState(
      input: BmiInputModel(
        age: 30,
        weight: 69,
        height: 175,
        gender: Gender.male,
      ),
      result: null,
    );
  }

  BmiInputState copyWith({
    int? age,
    int? weight,
    double? height,
    Gender? gender,
    BmiResultModel? result,
    bool clearResult = false,
  }) {
    return BmiInputState(
      input: input.copyWith(
        age: age,
        weight: weight,
        height: height,
        gender: gender,
      ),
      result: clearResult ? null : (result ?? this.result),
    );
  }
}
