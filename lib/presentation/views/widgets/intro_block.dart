
import 'package:flutter/material.dart';

class IntroBlock extends StatelessWidget {
  const IntroBlock({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.headlineMedium,
      textAlign: TextAlign.center,
    );
  }
}
