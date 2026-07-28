import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SocialButton extends StatelessWidget {
  final String iconPath;
  final VoidCallback onTap;

  const SocialButton({super.key, required this.iconPath, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        width: 90,
        height: 55,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Colors.white,

          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              offset: Offset(2, 2),
              blurRadius: 10,
              blurStyle: BlurStyle.normal,
            ),
          ],
        ),

        child: Center(child: Image.asset(iconPath, height: 26)),
      ),
    );
  }
}
