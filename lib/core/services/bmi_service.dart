import '../../data/models/bmi_input_model.dart';
import '../../data/models/bmi_result_model.dart';
import '../../presentation/views/widgets/gender.dart';

class BmiService {
  const BmiService();

  double calculateBmi({required int weightKg, required double heightCm}) {
    if (weightKg <= 0) {
      throw ArgumentError.value(weightKg, 'weightKg', 'must be > 0');
    }
    if (heightCm <= 0) {
      throw ArgumentError.value(heightCm, 'heightCm', 'must be > 0');
    }

    final heightInMeters = heightCm / 100;
    return weightKg / (heightInMeters * heightInMeters);
  }

  String categoryFromBmi(double bmi) {
    if (bmi < 18.5) {
      return 'UNDERWEIGHT BMI';
    }
    if (bmi < 25) {
      return 'NORMAL BMI';
    }
    if (bmi < 30) {
      return 'OVERWEIGHT BMI';
    }
    return 'OBESE BMI';
  }

  String descriptionFromBmi(double bmi) {
    if (bmi < 18.5) {
      return 'BMI less than 18.5 suggests a lower-than-healthy weight range.';
    }
    if (bmi < 25) {
      return 'BMI between 18.5 and 24.9 falls in the healthy range for most adults.';
    }
    if (bmi < 30) {
      return 'BMI between 25 and 29.9 suggests additional weight management may help.';
    }
    return 'BMI of 30 or more suggests a higher risk category and should be reviewed.';
  }

  String supportingLine({
    required Gender gender,
    required int age,
    required int weightKg,
    required double heightCm,
  }) {
    final genderLabel = gender == Gender.male ? 'Male' : 'Female';
    return '$genderLabel, $age years, $weightKg kg, ${heightCm.round()} cm';
  }

  String wholePart(double bmi) {
    return bmi.toStringAsFixed(2).split('.').first;
  }

  String fractionPart(double bmi) {
    return bmi.toStringAsFixed(2).split('.').last;
  }

  BmiResultModel buildResult(BmiInputModel input) {
    final bmi = calculateBmi(weightKg: input.weight, heightCm: input.height);
    return BmiResultModel(
      bmi: bmi,
      age: input.age,
      weight: input.weight,
      height: input.height,
      gender: input.gender,
      category: categoryFromBmi(bmi),
      description: descriptionFromBmi(bmi),
      supportingLine: supportingLine(
        gender: input.gender,
        age: input.age,
        weightKg: input.weight,
        heightCm: input.height,
      ),
      whole: wholePart(bmi),
      fraction: fractionPart(bmi),
    );
  }
}
