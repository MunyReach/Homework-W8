/*
Q1. 
1. intergrating with loop directly into the list : used for simple widgets creation. its easy for small list but ehen you need something  bigger, the logic mightr be hard to use.
2. using Map(): to make widgets out of a collection. 
*/ 

import 'package:flutter/material.dart';

List<String> colors = ["red", "blue", "green"];

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: ListView(
            children: [
              Label("Method 1: Loop in Array", bold: true),
              // TODO
              for (var color in colors) Label(color),
              Label("Method 2: Map", bold: true),
              ...colors.map((color)=> Label(color)).toList(),
              // TODO
              Label("Method 23: Dedicated Function", bold: true),

              // TODO
              ...buildColorLabels(),
            ],
          ),
        ),
      ),
    ),
  );
}

List<Widget> buildColorLabels() {
  return colors.map((color) => Label(color)).toList();
}

class Label extends StatelessWidget {
  const Label(this.text, {super.key, this.bold = false});

  final bool bold;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: (bold ? FontWeight.bold : FontWeight.normal),
      ),
    );
  }
}
