import 'package:bmi_app/core/utils/constants/app_styles.dart';
import 'package:bmi_app/presentation/views/bmi_input_view.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: AppStyles.theme(),
      home: const BmiInputView(),
    );
  }
}
