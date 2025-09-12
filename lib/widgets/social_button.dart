import 'package:flutter/material.dart';

class SocialButton extends StatelessWidget {
  final String text;
  final String imagePath;
  final VoidCallback onPressed;
  const SocialButton({
    super.key,
    required this.text,
    required this.imagePath,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 20.0),
      child: ElevatedButton.icon(
       onPressed:(){},
       icon: Image.asset(
        imagePath,
        height: 40,
        width: 40,
      ),
      label: Text(
       text,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Colors.black, 
      ),
      ),
      style: ElevatedButton.styleFrom(
       backgroundColor: Colors.white, 
       side: BorderSide(color: Colors.grey.shade300),
       shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      minimumSize: Size(double.infinity, 50),
      elevation: 0, 
      ),
      ),
    );
  }
}