import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomTextFormField extends StatelessWidget {
  CustomTextFormField({super.key, this.hintText,this.onChanged,this.obscureText = false});
  Function(String)? onChanged;
  String? hintText;
  bool?obscureText;
  @override
  Widget build(BuildContext context) {
    return TextFormField(

      obscureText:obscureText! ,
      // ignore: body_might_complete_normally_nullable
      validator: (value) {
        if(value!.isEmpty){
          return 'field is required';
        }
      },
      onChanged:onChanged ,
      decoration: InputDecoration(
        hintStyle: TextStyle(color: Colors.white),
        hintText: hintText,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        border: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
      ),
    );
  }
}


