import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'nextpage.dart';
import 'store/counter.dart';

class HomePage extends StatelessWidget {
  final Counter counter;

  const HomePage({super.key, required this.counter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Page"),
      centerTitle: true,
      ),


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
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => NextPage(counter: counter),
                    ));
              },
              child: const Text("Go to Next Page"),
            )
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: counter.increment,
        child: const Icon(Icons.add),
      ),
    );
  }
}
