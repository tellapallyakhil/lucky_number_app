import 'package:flutter/material.dart';

class GenerateButton extends StatelessWidget{
 final VoidCallback onPressed;
 const GenerateButton({super.key,required this.onPressed});
 @override
 Widget build(BuildContext context){
  return SizedBox(
   width:double.infinity,
   child:ElevatedButton.icon(
    onPressed:onPressed,
    icon:const Icon(Icons.search),
    label:const Padding(
     padding:EdgeInsets.symmetric(vertical:10),
     child:Text('Generate Lucky Numbers'),
    ),
   ),
  );
 }
}
