import 'package:flutter/material.dart';

class ExpectationSelector extends StatelessWidget{
 final String expectationType; // 'result_digit' or 'pattern'
 final int? selectedDigit;
 final ValueChanged<String> onExpectationChanged;
 final ValueChanged<int> onDigitSelected;
 const ExpectationSelector({
  super.key,
  required this.expectationType,
  required this.selectedDigit,
  required this.onExpectationChanged,
  required this.onDigitSelected,
 });
 @override
 Widget build(BuildContext context){
  final textTheme=Theme.of(context).textTheme;
  return Column(
   crossAxisAlignment:CrossAxisAlignment.start,
   children:[
    Text('Choose your preference',style:textTheme.titleMedium),
    const SizedBox(height:8),
    Row(
     children:[
      _buildOptionChip(
       context,
       value:'result_digit',
       label:'Final Result Digit',
       icon:Icons.filter_1,
      ),
      const SizedBox(width:8),
      _buildOptionChip(
       context,
       value:'pattern',
       label:'Digit Pattern',
       icon:Icons.grid_view,
      ),
     ],
    ),
    const SizedBox(height:12),
    if(expectationType=='result_digit')
     _buildDigitRow(context)
    else
     _buildPatternInfo(context),
   ],
  );
 }

 Widget _buildOptionChip(BuildContext context,{required String value,required String label,required IconData icon}){
  final bool isSelected=expectationType==value;
  return Expanded(
   child:GestureDetector(
    onTap:(){onExpectationChanged(value);},
    child:AnimatedContainer(
     duration:const Duration(milliseconds:200),
     padding:const EdgeInsets.symmetric(vertical:10,horizontal:8),
     decoration:BoxDecoration(
      color:isSelected?Colors.amber:Colors.white10,
      borderRadius:BorderRadius.circular(16),
      border:Border.all(
       color:isSelected?Colors.amber:Colors.white24,
      ),
     ),
     child:Row(
      mainAxisAlignment:MainAxisAlignment.center,
      children:[
       Icon(icon,size:18,color:isSelected?Colors.black:Colors.white70),
       const SizedBox(width:6),
       Flexible(
        child:Text(
         label,
         overflow:TextOverflow.ellipsis,
         style:TextStyle(
          fontSize:13,
          fontWeight:FontWeight.w500,
          color:isSelected?Colors.black:Colors.white70,
         ),
        ),
       ),
      ],
     ),
    ),
   ),
  );
 }

 Widget _buildDigitRow(BuildContext context){
  return Wrap(
   spacing:6,
   runSpacing:6,
   children:List.generate(9,(index){
    final digit=index+1;
    final bool isSelected=selectedDigit==digit;
    return ChoiceChip(
     label:Text('$digit'),
     selected:isSelected,
     onSelected:(_){onDigitSelected(digit);},
    );
   }),
  );
 }

 Widget _buildPatternInfo(BuildContext context){
  return Column(
   crossAxisAlignment:CrossAxisAlignment.start,
   children:const[
    Text('Pattern ideas (UI only now):'),
    SizedBox(height:4),
    Text('• Repeating: 1111, 7777'),
    Text('• Pairs: 1212, 3434'),
    Text('• Sequential: 1234'),
    SizedBox(height:4),
    Text('We will apply these patterns to last 4 digits for car numbers later.'),
   ],
  );
 }
}
