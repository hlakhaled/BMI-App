import 'package:bmi_app/core/services/bmi_service.dart';
import 'package:bmi_app/data/models/bmi_input_model.dart';
import 'package:bmi_app/presentation/views/widgets/gender.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BmiService', () {
    test('calculateBmi returns expected value for valid input', () {
      // Arrange
      const service = BmiService();

      // Act
      final result = service.calculateBmi(weightKg: 69, heightCm: 175);

      // Assert
      expect(result, closeTo(22.53, 0.01));
    });

    test('calculateBmi throws for non-positive weight', () {
      // Arrange
      const service = BmiService();

      // Act
      final call = () => service.calculateBmi(weightKg: 0, heightCm: 175);

      // Assert
      expect(call, throwsA(isA<ArgumentError>()));
    });

    test('calculateBmi throws for non-positive height', () {
      // Arrange
      const service = BmiService();

      // Act
      final call = () => service.calculateBmi(weightKg: 69, heightCm: 0);

      // Assert
      expect(call, throwsA(isA<ArgumentError>()));
    });

    test('categoryFromBmi returns UNDERWEIGHT BMI below 18.5', () {
      // Arrange
      const service = BmiService();

      // Act
      final result = service.categoryFromBmi(18.49);

      // Assert
      expect(result, 'UNDERWEIGHT BMI');
    });

    test('categoryFromBmi returns NORMAL BMI from 18.5 to 24.9', () {
      // Arrange
      const service = BmiService();

      // Act
      final atLowerBound = service.categoryFromBmi(18.5);
      final atUpperRange = service.categoryFromBmi(24.9);

      // Assert
      expect(atLowerBound, 'NORMAL BMI');
      expect(atUpperRange, 'NORMAL BMI');
    });

    test('categoryFromBmi returns OVERWEIGHT BMI from 25 to 29.9', () {
      // Arrange
      const service = BmiService();

      // Act
      final atLowerBound = service.categoryFromBmi(25);
      final atUpperRange = service.categoryFromBmi(29.9);

      // Assert
      expect(atLowerBound, 'OVERWEIGHT BMI');
      expect(atUpperRange, 'OVERWEIGHT BMI');
    });

    test('categoryFromBmi returns OBESE BMI for 30 and above', () {
      // Arrange
      const service = BmiService();

      // Act
      final result = service.categoryFromBmi(30);

      // Assert
      expect(result, 'OBESE BMI');
    });

    test('buildResult maps full BMI result data', () {
      // Arrange
      const service = BmiService();
      const input = BmiInputModel(
        age: 30,
        weight: 69,
        height: 175,
        gender: Gender.male,
      );

      // Act
      final result = service.buildResult(input);

      // Assert
      expect(result.bmi, closeTo(22.53, 0.01));
      expect(result.category, 'NORMAL BMI');
      expect(result.whole, '22');
      expect(result.fraction, '53');
      expect(result.supportingLine, 'Male, 30 years, 69 kg, 175 cm');
      expect(
        result.description,
        'BMI between 18.5 and 24.9 falls in the healthy range for most adults.',
      );
    });
  });
}
