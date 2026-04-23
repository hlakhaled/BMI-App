import 'package:bmi_app/main.dart';
import 'package:bmi_app/presentation/manager/bloc/bmi_input_bloc.dart';
import 'package:bmi_app/presentation/views/widgets/bmi_input_content.dart';
import 'package:bmi_app/presentation/views/widgets/bmi_result_content.dart';
import 'package:bmi_app/presentation/views/widgets/gender.dart';
import 'package:bmi_app/presentation/views/widgets/gender_selector.dart';
import 'package:bmi_app/presentation/views/widgets/intro_block.dart';
import 'package:bmi_app/presentation/views/widgets/measurement_card.dart';
import 'package:bmi_app/presentation/views/widgets/metric_stepper_card.dart';
import 'package:bmi_app/presentation/views/widgets/primary_action_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('input screen renders all BMI UI components', (
    WidgetTester tester,
  ) async {
    // Arrange
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    // Act
    await tester.pumpWidget(const MyApp());

    // Assert
    expect(find.byType(BmiInputContent), findsOneWidget);
    expect(find.byType(IntroBlock), findsOneWidget);
    expect(find.byType(MetricStepperCard), findsNWidgets(2));
    expect(find.byType(MeasurementCard), findsNWidgets(2));
    expect(find.byType(GenderSelector), findsOneWidget);
    expect(find.byType(Slider), findsOneWidget);
    expect(find.byType(PrimaryActionButton), findsOneWidget);
    expect(find.text('BMI Calculator'), findsOneWidget);
    expect(find.text('Age'), findsOneWidget);
    expect(find.text('Weight (KG)'), findsOneWidget);
    expect(find.text('Height (CM)'), findsOneWidget);
    expect(find.text('Gender'), findsOneWidget);
    expect(find.text('Calculate BMI'), findsOneWidget);
  });

  testWidgets('age and weight steppers update displayed values', (
    WidgetTester tester,
  ) async {
    // Arrange
    await tester.pumpWidget(const MyApp());
    expect(find.text('30'), findsOneWidget);
    expect(find.text('69'), findsOneWidget);

    // Act
    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.remove).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.add).at(1));
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('30'), findsOneWidget);
    expect(find.text('70'), findsOneWidget);
  });

  testWidgets('height slider and gender toggle update bloc state', (
    WidgetTester tester,
  ) async {
    // Arrange
    await tester.pumpWidget(const MyApp());
    final context = tester.element(find.byType(BmiInputContent));
    final bloc = BlocProvider.of<BmiInputBloc>(context);

    // Act
    await tester.drag(find.byType(Slider), const Offset(100, 0));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Female'));
    await tester.pumpAndSettle();

    // Assert
    expect(bloc.state.input.height, greaterThan(175));
    expect(bloc.state.input.gender, Gender.female);
  });

  testWidgets('calculate opens result screen and shows result UI components', (
    WidgetTester tester,
  ) async {
    // Arrange
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const MyApp());

    // Act
    await tester.ensureVisible(find.text('Calculate BMI'));
    await tester.tap(find.text('Calculate BMI'));
    await tester.pump();
    await tester.pumpAndSettle();

    // Assert
    expect(find.byType(BmiResultContent), findsOneWidget);
    expect(find.text('Body Mass Index'), findsOneWidget);
    expect(find.text('BMI Results'), findsOneWidget);
    expect(find.text('NORMAL BMI'), findsOneWidget);
    expect(find.text('Save the results'), findsOneWidget);
  });

  testWidgets('save button displays snackbar on result screen', (
    WidgetTester tester,
  ) async {
    // Arrange
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const MyApp());
    await tester.ensureVisible(find.text('Calculate BMI'));
    await tester.tap(find.text('Calculate BMI'));
    await tester.pump();
    await tester.pumpAndSettle();

    // Act
    await tester.tap(find.text('Save the results'));
    await tester.pump();

    // Assert
    expect(find.text('BMI results saved locally.'), findsOneWidget);
  });
}
