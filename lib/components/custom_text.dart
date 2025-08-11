import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({super.key,
    required this.txt,
     this.fontSize,
     this.fontWeight,
     this.color,
     this.maxLines,
  });
  final String txt ;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final int?  maxLines;

  
  

  @override
  Widget build(BuildContext context) {
    return Text(
      txt,
      maxLines: maxLines,
      style: TextStyle(
        
        fontSize: fontSize ?? 20,
        fontWeight: fontWeight ?? FontWeight.w400,
        color: color ?? Colors.blueGrey[900],
      ),
    );
  }
}