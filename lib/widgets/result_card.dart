import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget{
 final String number;
 final String description;
 final String? badge;
 const ResultCard({
  super.key,
  required this.number,
  required this.description,
  this.badge,
 });
 @override
 Widget build(BuildContext context){
  return Card(
   shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(16)),
   child:Padding(
    padding:const EdgeInsets.all(12),
    child:Column(
     crossAxisAlignment:CrossAxisAlignment.start,
     children:[
      Row(
       mainAxisAlignment:MainAxisAlignment.spaceBetween,
       children:[
        Text(
         number,
         style:const TextStyle(fontSize:18,fontWeight:FontWeight.bold),
        ),
        if(badge!=null)
         Container(
          padding:const EdgeInsets.symmetric(horizontal:8,vertical:4),
          decoration:BoxDecoration(
           borderRadius:BorderRadius.circular(12),
           color:Colors.amber.withOpacity(0.2),
          ),
          child:Text(
           badge!,
           style:const TextStyle(fontSize:11,fontWeight:FontWeight.w600),
          ),
         )
        else
         const Icon(Icons.star_border),
       ],
      ),
      const SizedBox(height:4),
      Text(
       description,
       style:const TextStyle(fontSize:12),
      ),
     ],
    ),
   ),
  );
 }
}
