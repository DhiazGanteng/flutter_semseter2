import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/kalkulator_bloc.dart';
import '../events/kalkulator_event.dart';
import '../states/kalkulator_state.dart';
import '../widgets/button.dart';
import '../widgets/textfield.dart';

class KalkulatorPage extends StatelessWidget {
  const KalkulatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final angka1Controller = TextEditingController();
    final angka2Controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Kalkulator BLoC')),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: KalkulatorTextField(
                    controller: angka1Controller,
                    label: 'Angka 1',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: KalkulatorTextField(
                    controller: angka2Controller,
                    label: 'Angka 2',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: ['+', '-', 'x', ':'].map((op) {
                return KalkulatorButton(
                  text: op,
                  onPressed: () {
                    final a = double.tryParse(angka1Controller.text) ?? 0;
                    final b = double.tryParse(angka2Controller.text) ?? 0;
                    context.read<CalculatorBloc>().add(HitungEvent(a, b, op));
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 30),

            BlocBuilder<CalculatorBloc, CalculatorState>(
              builder: (context, state) {
                return Center(
                  child: Text(
                    'Hasil: ${state.result}',
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: KalkulatorButton(
          text: 'RESET',
          onPressed: () {
            angka1Controller.clear();
            angka2Controller.clear();
            context.read<CalculatorBloc>().add(ResetEvent());
          },
        ),
      ),
    );
  }
}