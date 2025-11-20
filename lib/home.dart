import 'package:flutter/material.dart';
import 'package:test_app/cofee_pref.dart';
import 'package:test_app/stylingWidgets/custom_text_style.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My App Bar Title',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.brown[700],
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: Colors.brown[200],
            padding: EdgeInsets.all(20),
            child: CustomTextStyle(title: "This is my First Flutter app"),
          ),
          Container(
            color: Colors.brown[100],
            padding: EdgeInsets.all(20),
            child: CofeePref(),
          ),
          Expanded(
            child: Image.asset(
              'img/coffee_bg.jpg',
              fit: BoxFit.fitWidth,
              alignment: Alignment.bottomCenter,
            ),
          ),
        ],
      ),
    );
  }
}
