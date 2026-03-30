import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'store/counter.dart';

class NextPage extends StatelessWidget {
  final Counter counter;

  const NextPage({super.key, required this.counter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Next Page")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Counter Value:"),

            Observer(
              builder: (_) => Text(
                counter.count.toString(),
                style: const TextStyle(fontSize: 40),
              ),
            ),

            ElevatedButton(
              onPressed: counter.decrement,
              child: const Text("Decrement"),
            )
          ],
        ),
      ),
    );
  }
}
