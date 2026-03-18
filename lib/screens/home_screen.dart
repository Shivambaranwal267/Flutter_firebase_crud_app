import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_app/bloc/counter_bloc.dart';
import 'package:flutter_bloc_app/bloc/counter_event.dart';
import 'package:flutter_bloc_app/bloc/counter_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    debugPrint("UIBUILD");
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BlocBuilder<CounterBloc, CounterState>(
              builder: (context, state) {
                return Text(
                  state.counter.toString(),
                  style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
                );
              },
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: () => context.read<CounterBloc>().add(DecrementEvent()), child: Icon(Icons.remove)),
                SizedBox(width: 20),
                ElevatedButton(
                    onPressed: () => context.read<CounterBloc>().add(IncrementEvent()), child: Icon(Icons.add)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
