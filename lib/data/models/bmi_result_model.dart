import '../../presentation/views/widgets/gender.dart';

class BmiResultModel {
  const BmiResultModel({
    required this.bmi,
    required this.age,
    required this.weight,
    required this.height,
    required this.gender,
    required this.category,
    required this.description,
    required this.supportingLine,
    required this.whole,
    required this.fraction,
  });

  final double bmi;
  final int age;
  final int weight;
  final double height;
  final Gender gender;
  final String category;
  final String description;
  final String supportingLine;
  final String whole;
  final String fraction;
}
