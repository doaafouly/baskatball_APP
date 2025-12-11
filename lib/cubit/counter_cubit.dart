import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_stata.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterInitial());

  int teamPointerA = 0;
  int teamPointerB = 0;

  void teamIncrement({required String team, required int buttonNumber}) {
    if (team == 'A') {
      teamPointerA += buttonNumber;
      emit(CounterAIncrementState());
    } else {
      teamPointerB += buttonNumber;
      emit(CounterBIncrementState());
    }
  }

  void reset() {
    teamPointerA = 0;
    teamPointerB = 0;
    emit(CounterInitial());
  }
}
