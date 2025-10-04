import 'package:flutter/material.dart';
import 'package:dam/widget/counter.dart';

//Principal App Main
void main() {
  runApp(const MyApp());
}

// App wrapper compatible con tests y capturas
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterScreen(),
    ); // MaterialApp
  }
}