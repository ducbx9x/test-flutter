import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test/bloc/counter_bloc.dart';
import 'package:test/di.dart';

class DetailProviderPage extends StatelessWidget {
  const DetailProviderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt.get<CounterBloc>(),
      child: const DetailPage(),
    );
  }
}

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CounterBloc counterBloc = context.read();

    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: BlocBuilder<CounterBloc, CounterState>(
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(state.count.toString(), style: TextStyle(fontSize: 50)),
                ElevatedButton(
                  onPressed: () {
                    counterBloc.add(CounterEvent.increment());
                  },
                  child: Text("Push"),
                ),
                ElevatedButton(
                  onPressed: () {
                    counterBloc.add(CounterEvent.decrement());
                  },
                  child: Text("Decrement"),
                )
              ]
            );
          }
        )
      )
    );
  }
}
