import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SubjectTile extends StatelessWidget {
  final int index;
  final String subjectName;
  final bool isSelected;
  final VoidCallback onTap;

  const SubjectTile({
    super.key,
    required this.index,
    required this.subjectName,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    String firstLetter = subjectName.isNotEmpty ? subjectName[0].toUpperCase() : '?';
    Color color = Colors.primaries[firstLetter.codeUnitAt(0) % Colors.primaries.length];

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0D2B7C) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 3,),
            CircleAvatar(
              radius: 22,
              backgroundColor: isSelected ? Colors.green : color,
              child: Text(
                firstLetter,
                style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 23,
                    color: Colors.white,
                    fontFamily: "Kanit"
                ),
              ),
            ),
            Flexible(
              child: Text(
                subjectName,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                  color: isSelected ? Colors.white : Color(0xFF15088B),
                  fontFamily: "Kanit"
                ),
              ),
            ),

            Image.asset(
              'assets/images/back_arrow.png',
              height: 13,
              width: 23,
            ),
            SizedBox(height: 3,),
          ],
        ),
      ),
    );
  }
}

