import 'package:flutter/material.dart';

class CoffeePrefs extends StatelessWidget {
  const CoffeePrefs({super.key});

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
            Text("+"),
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
            Text("+"),
          ],
        ),
      ],
    );
  }
}
