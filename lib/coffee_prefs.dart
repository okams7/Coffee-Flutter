import 'package:flutter/material.dart';

class CoffeePrefs extends StatelessWidget {
  const CoffeePrefs({super.key});

  void IncreaseStrength() {
    print("Increase coffee strength");
  }

  void IncreaseSugar() {
    print("Increase coffee sugar");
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
            Text("3"),
            Expanded(child: SizedBox()),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.brown,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                IncreaseStrength();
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
            Text("3"),
            Expanded(child: SizedBox()),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.brown,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                IncreaseSugar();
              },
              child: Text("+"),
            ),
          ],
        ),
      ],
    );
  }
}
