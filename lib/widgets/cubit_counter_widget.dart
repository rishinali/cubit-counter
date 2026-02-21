import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/counter_cubit.dart';

class CubitCounterWidget extends StatelessWidget {
  const CubitCounterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Counter'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Cubit Counter value:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              // We don't need to use BlocConsumer here as we only need to
              // update the widget with the new state
              // BlocBuilder is the correct widget to use, used below.
              BlocConsumer<CounterCubit, int>(
                listener: (_, __) {},
                builder: (context, count) {
                  return Text(
                    count.toString(),
                    style: const TextStyle(
                      fontSize: 32.0,
                    ),
                  );
                },
              ),
              BlocBuilder<CounterCubit, int>(builder: (context, count) {
                return Text(
                  '# ${count.toString()}',
                  style: const TextStyle(
                    fontSize: 32.0,
                  ),
                );
              }),
            ],
          ),
        ),
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              onPressed: context.read<CounterCubit>().increment,
              child: const Icon(Icons.add),
            ),
            const SizedBox(height: 16.0),
            FloatingActionButton(
              onPressed: context.read<CounterCubit>().decrement,
              child: const Icon(Icons.remove),
            ),
          ],
        ),
      ),
    );
  }
}
