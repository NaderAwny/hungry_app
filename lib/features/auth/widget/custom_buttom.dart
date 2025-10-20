 import 'package:flutter/material.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class CustomButtom extends StatelessWidget{
 final String text;
final Function()? function;
 final Color ?color;
 final Color ?colorstext;
  const CustomButtom({super.key, required this.text,  this.function, this.color, this.colorstext});
  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
                    onTap: function,
                    child: Container(
                      height: 48,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7),
                       color: color,
                        border: BoxBorder.all(color: Colors.grey)
                      ),

                      child: Center(
                        child: CustomText(
                          text: text,
                          color: colorstext,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  );
  }
}