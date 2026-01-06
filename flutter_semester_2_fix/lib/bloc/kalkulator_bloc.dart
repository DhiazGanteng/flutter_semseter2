import 'package:flutter_bloc/flutter_bloc.dart';
import '../events/kalkulator_event.dart';
import '../states/kalkulator_state.dart';

class CalculatorBloc extends Bloc<KalkulatorEvent, CalculatorState> {
  CalculatorBloc() : super(CalculatorState(0)) {
    on<HitungEvent>((event, emit) {
      double hasil = 0;
      switch (event.operator) {
        case '+':
          hasil = event.a + event.b;
          break;
        case '-':
          hasil = event.a - event.b;
          break;
        case 'x':
          hasil = event.a * event.b;
          break;
        case ':':
          hasil = event.b == 0 ? 0 : event.a / event.b;
          break;
      }
      emit(CalculatorState(hasil));
    });

    
  }
}
