import 'package:baskatball/cubit/counter_cubit.dart';
import 'package:baskatball/cubit/counter_stata.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const Basketball());
}

class Basketball extends StatefulWidget {
  const Basketball({super.key});

  @override
  State<Basketball> createState() => _BasketballState();
}

class _BasketballState extends State<Basketball> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.orange,
            title: const Text(
              'Basketball Score',
              style: TextStyle(color: Colors.white),
            ),
            centerTitle: true,
          ),
          body: BlocBuilder<CounterCubit, CounterState>(
            builder: (context, state) {
              var cubit = BlocProvider.of<CounterCubit>(context);
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Team A
                      Column(
                        children: [
                          const Text(
                            'Team A',
                            style: TextStyle(
                                fontSize: 30, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '${cubit.teamPointerA}',
                            style: const TextStyle(fontSize: 82),
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: () =>
                                cubit.teamIncrement(team: 'A', buttonNumber: 1),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange),
                            child: const Text(
                              'Add 1 Point',
                              style:
                                  TextStyle(color: Colors.black, fontSize: 20),
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () =>
                                cubit.teamIncrement(team: 'A', buttonNumber: 2),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange),
                            child: const Text(
                              'Add 2 Points',
                              style:
                                  TextStyle(color: Colors.black, fontSize: 20),
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () =>
                                cubit.teamIncrement(team: 'A', buttonNumber: 3),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange),
                            child: const Text(
                              'Add 3 Points',
                              style:
                                  TextStyle(color: Colors.black, fontSize: 20),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(
                        height: 300,
                        child: VerticalDivider(
                          thickness: 2,
                          color: Colors.grey,
                        ),
                      ),

                      // Team B
                      Column(
                        children: [
                          const Text(
                            'Team B',
                            style: TextStyle(
                                fontSize: 30, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '${cubit.teamPointerB}',
                            style: const TextStyle(fontSize: 82),
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: () =>
                                cubit.teamIncrement(team: 'B', buttonNumber: 1),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange),
                            child: const Text(
                              'Add 1 Point',
                              style:
                                  TextStyle(color: Colors.black, fontSize: 20),
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () =>
                                cubit.teamIncrement(team: 'B', buttonNumber: 2),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange),
                            child: const Text(
                              'Add 2 Points',
                              style:
                                  TextStyle(color: Colors.black, fontSize: 20),
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () =>
                                cubit.teamIncrement(team: 'B', buttonNumber: 3),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange),
                            child: const Text(
                              'Add 3 Points',
                              style:
                                  TextStyle(color: Colors.black, fontSize: 20),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () => cubit.reset(),
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    child: const Text(
                      'Reset',
                      style: TextStyle(color: Colors.white, fontSize: 22),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
