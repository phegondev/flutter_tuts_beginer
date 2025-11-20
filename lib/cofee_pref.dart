import 'package:flutter/material.dart';
import 'package:test_app/stylingWidgets/custom_button.dart';
import 'package:test_app/stylingWidgets/custom_text_style.dart';

class CofeePref extends StatefulWidget {
  const CofeePref({super.key});

  @override
  State<CofeePref> createState() => _CofeePrefState();
}

class _CofeePrefState extends State<CofeePref> {
  int strength = 1;
  int sugars = 0;

  void increaseStrength() {
    setState(() {
      strength = strength < 5 ? strength + 1 : 1;
    });
  }

  void increaseSugar() {
    setState(() {
      sugars = sugars < 5 ? sugars + 1 : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            CustomTextStyle(title: 'Strength: '),
            for (int i = 0; i < strength; i++)
              Image.asset(
                'img/coffee_bean.png',
                width: 25,
                color: Colors.brown[100],
                colorBlendMode: BlendMode.multiply,
              ),
            Expanded(child: SizedBox()),
            CustomButton(onPressed: increaseStrength, child: Text('+')),
          ],
        ),
        Row(
          // crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextStyle(title: 'Sugar: '),
            if(sugars == 0) CustomTextStyle(title: 'No sugar'),
            for (int i = 0; i < sugars; i++)
              Image.asset(
                'img/coffee_bean.png',
                width: 25,
                color: Colors.brown[100],
                colorBlendMode: BlendMode.multiply,
              ),
            Expanded(child: SizedBox()),
            CustomButton(onPressed: increaseSugar, child: Text('+')),
          ],
        ),
      ],
    );
  }
}
