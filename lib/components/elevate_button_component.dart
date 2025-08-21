import 'package:flutter/material.dart';

class ElevatedButtonComponent extends StatelessWidget{
  final String label;
  final VoidCallback? onPressed;
  
  //Personalização
final Color backgroundColor;
final Color foregroundColor;
final EdgeInsetsGeometry padding;
final double radius;
final double fontSize;

  ElevatedButtonComponent({
    super.key,
    required this.label,
    required this.onPressed,
    
    this.backgroundColor = Colors.green,
    this.foregroundColor = Colors.black,
    this.fontSize = 20,
    this.padding = const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
    this.radius = 15
});
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: onPressed, 
        child: Text(label)
    );
  }



  
  
}