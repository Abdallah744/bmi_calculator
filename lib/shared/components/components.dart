
// ignore_for_file: use_function_type_syntax_for_parameters

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// login or register button

 Widget defaultButton({
  double width = double.infinity,
  Color background = Colors.blue,
  bool isUpperCase = true,
  double radius = 10.0,
  required Function() function,
  required String text,
 }) =>
   Container(
     width: width,
     height: 40.0,
     decoration: BoxDecoration(
       borderRadius: BorderRadius.circular(radius),
       color: background,
     ),
     child: MaterialButton(
       onPressed: function,
       child: Text(
         text.toUpperCase(),
         style: TextStyle(
           color: Colors.white,
           fontSize: 20.0,
           fontWeight: FontWeight.bold,
         ),
       ),
     ),
  );
// password FormFiled Box
 Widget passwordTextFormField(
     {
       required TextEditingController controller,
       required TextInputType type,
       Function? onSubmit,
       Function? onTap,
       required bool isPassword,
       required String? Function(String?) validate,
       required String label,
       required Widget prefix,
       Widget suffix = const Icon(Icons.remove_red_eye),
       required Function() suffixPressed,
       bool isClickable = true,
     }) =>
     TextFormField(
       decoration: InputDecoration(
       border: OutlineInputBorder(),
       labelText: label,
       prefixIcon: prefix,
       suffixIcon: IconButton(
       onPressed: suffixPressed,
       icon: suffix,
     ),
   ),
   keyboardType: type,
   controller: controller,
   validator: validate,
   obscureText: isPassword,
 );
// email FormFiled Box
Widget emailTextFormField(
    {
      required TextEditingController controller,
      required TextInputType type,
      Function? onSubmit,
      Function? onTap,
      required String? Function(String?) validate,
      required String label,
      required Widget prefix,
      bool isClickable = true,
    }) =>
    TextFormField(
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: label,
        prefixIcon: prefix,
      ),
      keyboardType: type,
      validator: validate,
      controller: controller,
    );
// name FormFiled Box
Widget nameTextFormField(
    {
      required TextEditingController controller,
      required TextInputType type,
      Function? onSubmit,
      Function? onTap,
      required String? Function(String?) validate,
      required String label,
      bool isClickable = true,
    }) =>
    TextFormField(
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: label,
      ),
      keyboardType: type,
      controller: controller,
      validator: validate,
    );