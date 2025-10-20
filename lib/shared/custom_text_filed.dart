import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hungry/core/constants/app_colors.dart';

class CustomTextFiled extends StatefulWidget {
  final bool ispassword;
  final String hintText;
  final TextEditingController controller;

  const CustomTextFiled({
    super.key,
    required this.ispassword,
    required this.hintText,
    required this.controller,
  });

  @override
  State<CustomTextFiled> createState() => _CustomTextFiledState();
}

class _CustomTextFiledState extends State<CustomTextFiled> {
  late bool obscureText;

  @override
  void initState() {
    super.initState();
    obscureText = widget.ispassword;
  }
void change_obscure(){

  
setState(() {
  obscureText=!obscureText;
});
}
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      cursorColor: AppColors.primaryColor,
      validator: (value) {
        if (value==null|| value.isEmpty){
return ' please fill${widget.hintText}';
          
        }
      return  null;
      },
      obscureText: obscureText,
      cursorHeight: 20,
      decoration: InputDecoration(
        suffixIcon:widget.ispassword?
        
        
         GestureDetector(
          onTap: () {
change_obscure();

          },
          
          child: Icon(obscureText ?CupertinoIcons.eye_slash : CupertinoIcons.eye)):null,

        border: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        hintText: widget.hintText,
        fillColor: Colors.white,
        filled: true,
      ),
    );
  }
}
