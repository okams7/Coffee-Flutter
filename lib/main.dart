import 'package:coffee/home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: Home()));
}

class Sandbox extends StatelessWidget {
  const Sandbox({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sandbox"),
        centerTitle: true,
        backgroundColor: Colors.grey[400],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(color: Colors.red, width: 100, child: Text("One")),
          Container(color: Colors.green, width: 200, child: Text("Two")),
          Container(color: Colors.blue, width: 300, child: Text("Three")),
        ],
      ),
    );
  }
}
