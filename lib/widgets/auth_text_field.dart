import 'package:flutter/material.dart';

class AuthTextField extends StatelessWidget {
  final String hintText;
  const AuthTextField({required this.hintText});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 350,
      height: 59,
      child: TextField(
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: Color(0xff828282)),
          filled: true,
          fillColor: Color(0xff16181C),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
