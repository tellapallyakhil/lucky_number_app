import 'package:flutter/material.dart';

class NumberTypeToggle extends StatelessWidget{
 final String currentType;
 final ValueChanged<String> onChanged;
 const NumberTypeToggle({super.key,required this.currentType,required this.onChanged});
 @override
 Widget build(BuildContext context){
  return Row(
   mainAxisAlignment:MainAxisAlignment.center,
   children:[
    _buildButton(context,'Car','🚗 Car Number'),
    const SizedBox(width:8),
    _buildButton(context,'Mobile','📱 Mobile Number'),
   ],
  );
 }

 Widget _buildButton(BuildContext context,String value,String label){
  final bool isSelected=currentType==value;
  return Expanded(
   child:GestureDetector(
    onTap:(){onChanged(value);},
    child:AnimatedContainer(
     duration:const Duration(milliseconds:200),
     padding:const EdgeInsets.symmetric(vertical:12,horizontal:8),
     decoration:BoxDecoration(
      color:isSelected?Colors.amber:Colors.white10,
      borderRadius:BorderRadius.circular(16),
      border:Border.all(
       color:isSelected?Colors.amber:Colors.white24,
      ),
     ),
     child:Center(
      child:Text(
       label,
       style:TextStyle(
        fontWeight:FontWeight.w600,
        color:isSelected?Colors.black:Colors.white70,
       ),
      ),
     ),
    ),
   ),
  );
 }
}
