import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<int> {
  // Initial value of the counter cubit is set to 0
  CounterCubit() : super(0);

  void increment() {
    // Incrementing and emitting the new state
    emit(state + 1);
  }

  void decrement() {
    // If the state is 0, prevent decrementing it further
    if (state == 0) return;
    emit(state - 1);
  }
}
