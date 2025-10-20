import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Search extends  StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return   Material(
                    elevation: 2,
                    borderRadius: BorderRadius.circular(12),
                    shadowColor: Colors.grey,
                    child: TextField(
                    
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        prefixIcon: Icon(CupertinoIcons.search),
                        hintText: 'Search...',
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.white),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                      ),
                    ),
                  );
  }
}