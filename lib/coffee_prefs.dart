import 'package:flutter/material.dart';

class CoffeePrefs extends StatefulWidget {
  const CoffeePrefs({super.key});

  @override
  State<CoffeePrefs> createState() => _CoffeePrefsState();
}

class _CoffeePrefsState extends State<CoffeePrefs> {
  int strength = 1;
  int sugar = 1;

  void increaseStrength() {
    setState(() {
      strength = strength < 5 ? strength + 1 : 1;
    });
    print("Increase coffee strength $strength");
  }

  void increaseSugar() {
    setState(() {
      sugar = sugar < 5 ? sugar + 1 : 0;
    });
    print("Increase coffee sugar $sugar");
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Image.asset('assets/img/coffee-beans.png', width: 20),
            SizedBox(width: 5),
            Text("Strength:"),
            SizedBox(width: 5),
            Text("$strength"),
            Expanded(child: SizedBox()),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.brown,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                increaseStrength();
              },
              child: Text("+"),
            ),
          ],
        ),
        Row(
          children: [
            Image.asset('assets/img/sugar-cube.png', width: 20),
            SizedBox(width: 5),
            Text("Sugars:"),
            SizedBox(width: 5),
            Text("$sugar"),
            Expanded(child: SizedBox()),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.brown,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                increaseSugar();
              },
              child: Text("+"),
            ),
          ],
        ),
      ],
    );
  }
}
