import '../../presentation/views/widgets/gender.dart';

class BmiInputModel {
  const BmiInputModel({
    required this.age,
    required this.weight,
    required this.height,
    required this.gender,
  });

  final int age;
  final int weight;
  final double height;
  final Gender gender;

  BmiInputModel copyWith({
    int? age,
    int? weight,
    double? height,
    Gender? gender,
  }) {
    return BmiInputModel(
      age: age ?? this.age,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      gender: gender ?? this.gender,
    );
  }
}
