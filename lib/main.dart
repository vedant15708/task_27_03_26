import 'package:flutter/material.dart';
import 'package:task_27_03_26/store/counter.dart';
import 'homepage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final counter = Counter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(counter: counter),
    );
  }
}
