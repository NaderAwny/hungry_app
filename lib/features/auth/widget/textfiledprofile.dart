import 'package:flutter/material.dart';

class Textfiledprofile  extends StatelessWidget{
  final TextEditingController controller;
  String labeltext;

   Textfiledprofile({super.key, required this.controller,required this.labeltext});

  @override
  Widget build(BuildContext context) {
    return   TextField(
                controller: controller,
              cursorColor: Colors.white,
              style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: labeltext,
                  labelStyle: TextStyle(color: Colors.white),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                      borderRadius: BorderRadius.circular(15)
                  ),
                ),
              );
  }
}