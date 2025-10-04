import 'package:flutter/material.dart';
import 'package:dam/widget/button.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int counter = 10;

  void incrementCounter() {
    setState(() {
      counter++;
    });
  }

  void decrementCounter() {
    setState(() {
      counter--;
    });
  }

  void resetCounter() {
    setState(() {
      counter = 10;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Counter App"),
        actions: [
          IconButton(
            onPressed: resetCounter,
            icon: const Icon(Icons.refresh_outlined),
          ),
        ],
      ), // AppBar
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "$counter",
              style: const TextStyle(
                fontSize: 160,
                fontWeight: FontWeight.w100,
              ),
            ), // Text
            Text(
              "Clicks",
              style: TextStyle(fontSize: 25),
            ), // Text
          ],
        ), // Column
      ), // Center
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          MyButton(
            icon: Icons.refresh_outlined,
            onPress: resetCounter,
            tooltip: 'Reiniciar',
          ),
          const SizedBox(height: 10),
          MyButton(
            icon: Icons.plus_one_outlined,
            onPress: incrementCounter,
            backgroundColor: const Color.fromARGB(255, 18, 146, 22),
            tooltip: 'Incrementar',
          ),
          const SizedBox(height: 10),
          MyButton(
            icon: Icons.exposure_minus_1_outlined,
            onPress: decrementCounter,
            
            backgroundColor: Colors.red,
            tooltip: 'Decrementar',
            
          ),
        ],
      ), // Column
    ); // Scaffold
  }
}