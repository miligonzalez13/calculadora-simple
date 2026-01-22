import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  final String text;
  final Color bgColor;
  final Function onPressed;
  final bool big;

  const CalculatorButton({
    super.key,
    required this.text,
    required this.bgColor,
    required this.onPressed,
    this.big = false,
  });

  @override
  Widget build(BuildContext context) {
    // Si el texto es '0', cambia la alineación y el padding para que se vea más grande
    if (text == '0') {
      return Container(
        margin: const EdgeInsets.all(10),
        child: MaterialButton(
          padding: const EdgeInsets.only(left: 30, right: 30),
          onPressed: () => onPressed(),
          color: bgColor,
          shape: const StadiumBorder(),
          child: Text(this.text, style: TextStyle(fontSize: 30)),
        ),
      );
    }

    // Botones normales
    return Container(
      margin: const EdgeInsets.all(10),
      child: MaterialButton(
        height: 80,
        onPressed: () => onPressed(),
        color: bgColor,
        shape: const CircleBorder(),
        child: Text(
          this.text,
          style: TextStyle(fontSize: 30),
        ),
      ),
    );
  }
}
