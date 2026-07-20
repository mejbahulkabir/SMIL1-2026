import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MenuTile extends StatelessWidget {
  final String iconPath;
  final String title;
  final Color bgColor;
  final Color textColor;
  final Color arrowColor;

  const MenuTile({
    super.key,
    required this.iconPath,
    required this.title,
    required this.bgColor,
    required this.textColor,
    required this.arrowColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          if (bgColor == Colors.white)
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(iconPath, height: 40),
          Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: textColor,
                fontFamily: "Kanit"
              ),
            ),
          Icon(Icons.arrow_forward_rounded, color: arrowColor,size: 30,),
        ],
      ),
    );
  }
}
