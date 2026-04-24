import 'package:flutter/material.dart';
import 'package:nice_buttons/nice_buttons.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final Function() onTap;
  const CustomButton({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
      ),
      child: NiceButtons(
        stretch: false,
        gradientOrientation: GradientOrientation.Horizontal,
        startColor: Colors.lightGreenAccent,
        endColor: Colors.black38,
        borderColor: Colors.white,
        borderRadius: 32,
        onTap: (finish) {
          onTap.call();
        },
        child: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            shadows: [BoxShadow(color: Colors.black, blurRadius: 8)],
          ),
        ),
      ),
    );
  }
}
