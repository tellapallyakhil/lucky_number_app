import 'package:flutter/material.dart';

class PrefixInputField extends StatelessWidget{
 final TextEditingController controller;
 final String numberType;
 const PrefixInputField({super.key,required this.controller,required this.numberType});
 @override
 Widget build(BuildContext context){
  final String label=numberType=='Car'
   ?'Enter vehicle series / prefix'
   :'Enter mobile series / prefix';
  final String hint=numberType=='Car'
   ?'e.g. TS09, KA01, AP28'
   :'e.g. 98, 97, 96';
  return TextField(
   controller:controller,
   decoration:InputDecoration(
    labelText:label,
    hintText:hint,
   ),
  );
 }
}
