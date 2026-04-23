import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/services/bmi_service.dart';
import 'bmi_input_event.dart';
import 'bmi_input_state.dart';

class BmiInputBloc extends Bloc<BmiInputEvent, BmiInputState> {
  BmiInputBloc({BmiService? bmiService})
    : _bmiService = bmiService ?? const BmiService(),
      super(BmiInputState.initial()) {
    on<BmiAgeDecremented>((event, emit) {
      emit(state.copyWith(
        age: math.max(1, state.input.age - 1),
        clearResult: true,
      ));
    });

    on<BmiAgeIncremented>((event, emit) {
      emit(state.copyWith(age: state.input.age + 1, clearResult: true));
    });

    on<BmiWeightDecremented>((event, emit) {
      emit(state.copyWith(
        weight: math.max(1, state.input.weight - 1),
        clearResult: true,
      ));
    });

    on<BmiWeightIncremented>((event, emit) {
      emit(state.copyWith(weight: state.input.weight + 1, clearResult: true));
    });

    on<BmiHeightChanged>((event, emit) {
      emit(state.copyWith(height: event.value, clearResult: true));
    });

    on<BmiGenderChanged>((event, emit) {
      emit(state.copyWith(gender: event.gender, clearResult: true));
    });

    on<BmiCalculateRequested>((event, emit) {
      final result = _bmiService.buildResult(state.input);
      emit(state.copyWith(result: result));
    });

    on<BmiResultConsumed>((event, emit) {
      emit(state.copyWith(clearResult: true));
    });
  }

  final BmiService _bmiService;
}
