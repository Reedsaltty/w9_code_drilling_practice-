// Problem: the parent can't know which fruit was tapped.
// Fix:

import 'package:flutter/material.dart';

class FruitButton extends StatefulWidget {
  const FruitButton({super.key, required this.fruit, required this.onSelected});

  final String fruit;
  final void Function(String) onSelected;

  @override
  State<FruitButton> createState() => _FruitButtonState();
}

class _FruitButtonState extends State<FruitButton> {


  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed:()=> widget.onSelected(widget.fruit),
      child: Text(widget.fruit),
    );
  }
}
