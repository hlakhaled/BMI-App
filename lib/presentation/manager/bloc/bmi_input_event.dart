import '../../views/widgets/gender.dart';

abstract class BmiInputEvent {
  const BmiInputEvent();
}

class BmiAgeDecremented extends BmiInputEvent {
  const BmiAgeDecremented();
}

class BmiAgeIncremented extends BmiInputEvent {
  const BmiAgeIncremented();
}

class BmiWeightDecremented extends BmiInputEvent {
  const BmiWeightDecremented();
}

class BmiWeightIncremented extends BmiInputEvent {
  const BmiWeightIncremented();
}

class BmiHeightChanged extends BmiInputEvent {
  const BmiHeightChanged(this.value);

  final double value;
}

class BmiGenderChanged extends BmiInputEvent {
  const BmiGenderChanged(this.gender);

  final Gender gender;
}

class BmiCalculateRequested extends BmiInputEvent {
  const BmiCalculateRequested();
}

class BmiResultConsumed extends BmiInputEvent {
  const BmiResultConsumed();
}
