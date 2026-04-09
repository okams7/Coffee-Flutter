import 'package:coffee/coffee_prefs.dart';
import 'package:coffee/custom_widgets/styled_body_text.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String _coffeeLabel = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Coffee",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.brown[500],
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              style: TextStyle(color: Colors.brown[900]),
              decoration: InputDecoration(
                label: Text("Coffee label"),
                labelStyle: TextStyle(color: Colors.brown[700]),
                filled: true,
                fillColor: Colors.brown[100],
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.brown.shade900,
                    width: 2.0,
                  ),
                ),
                // Border when the field is clicked/active
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.brown.shade400,
                    width: 1.0,
                  ),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _coffeeLabel = value;
                });
                print(_coffeeLabel);
              },
            ),
          ),
          Container(
            color: Colors.brown[200],
            padding: EdgeInsets.all(20),
            child: StyledBodyText("How i like my coffee.."),
          ),
          Container(
            color: Colors.brown[100],
            padding: EdgeInsets.all(20),
            child: CoffeePrefs(),
          ),
          Expanded(
            child: Image.asset(
              "assets/img/coffee_bg.jpg",
              fit: BoxFit.fitWidth,
              alignment: Alignment.bottomCenter,
            ),
          ),
        ],
      ),
    );
  }
}
