import 'package:flutter/material.dart';

class DefualtElevatedButton extends StatelessWidget {
  String label;
  VoidCallback onPressed;

  DefualtElevatedButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        fixedSize: Size(MediaQuery.sizeOf(context).width, 56),
      ),
      
      onPressed: onPressed, child: Text(label , style: Theme.of(context).textTheme.labelLarge,));
  }
}
