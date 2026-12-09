import 'package:flutter/material.dart';
import '../widgets/prefix_input_field.dart';
import '../widgets/generate_button.dart';
import '../widgets/result_card.dart';

class VehicleLuckyScreen extends StatefulWidget{
 const VehicleLuckyScreen({super.key});
 @override
 State<VehicleLuckyScreen> createState()=>_VehicleLuckyScreenState();
}

class _VehicleLuckyScreenState extends State<VehicleLuckyScreen>{
 final TextEditingController prefixController=TextEditingController();
 final TextEditingController rangeStartController=TextEditingController();
 final TextEditingController rangeEndController=TextEditingController();

 DateTime? selectedDob;
 int? luckyDigit;
 List<String> results=[];

 int _digitSum(String s){
  int sum=0;
  for(final ch in s.split('')){
   if(RegExp(r'\d').hasMatch(ch)){
    sum+=int.parse(ch);
   }
  }
  return sum;
 }

 int _reduceToSingleDigit(int n){
  while(n>9){
   int temp=0;
   while(n>0){
    temp+=n%10;
    n~/=10;
   }
   n=temp;
  }
  return n;
 }

 void _updateLuckyFromDob(DateTime dob){
  final dobStr=
   dob.day.toString().padLeft(2,'0')+
   dob.month.toString().padLeft(2,'0')+
   dob.year.toString();
  final sum=_digitSum(dobStr);
  final single=_reduceToSingleDigit(sum);
  setState((){
   selectedDob=dob;
   luckyDigit=single;
  });
 }

 Future<void> _pickDob()async{
  final now=DateTime.now();
  final picked=await showDatePicker(
   context:context,
   initialDate:DateTime(now.year-20),
   firstDate:DateTime(1900),
   lastDate:now,
  );
  if(picked!=null){
   _updateLuckyFromDob(picked);
  }
 }

 void _showError(String msg){
  ScaffoldMessenger.of(context).showSnackBar(
   SnackBar(content:Text('$msg  Please re-enter the details.')),
  );
 }

 bool _isWithinCarRange(String last4,int? start,int? end){
  if(start==null||end==null)return true;
  final value=int.parse(last4);
  return value>=start && value<=end;
 }

 bool _isFancyNumber(String number){
  final digits=number.replaceAll(RegExp(r'\D'),'');
  if(digits.length<4)return false;
  final last4=digits.substring(digits.length-4);
  final chars=last4.split('');
  final bool allSame=chars.every((c)=>c==chars[0]);
  final bool pairPattern=last4[0]==last4[2] && last4[1]==last4[3] && last4[0]!=last4[1];
  const ascBase='0123456789';
  const descBase='9876543210';
  final bool asc=ascBase.contains(last4);
  final bool desc=descBase.contains(last4);
  return allSame||pairPattern||asc||desc;
 }

 String _buildDescription(String number){
  final match=RegExp(r'(\d{4})$').firstMatch(number);
  if(match!=null){
   final last4=match.group(1)!;
   final sum=_digitSum(last4);
   final reduced=_reduceToSingleDigit(sum);
   return 'Last 4 digits: $last4 → sum $sum → $reduced';
  }
  return 'Last 4 digits will be used for luck calculation.';
 }

 void _onGeneratePressed(){
  FocusScope.of(context).unfocus();
  final prefix=prefixController.text.trim();

  if(prefix.isEmpty){
   _showError('Please enter vehicle series / prefix.');
   return;
  }
  if(luckyDigit==null){
   _showError('Please select your Date of Birth.');
   return;
  }

  final startText=rangeStartController.text.trim();
  final endText=rangeEndController.text.trim();
  int? carStart,carEnd;

  if(startText.isNotEmpty || endText.isNotEmpty){
   if(startText.isEmpty || endText.isEmpty){
    _showError('Both start and end of range are required.');
    return;
   }
   if(!RegExp(r'^\d{1,4}$').hasMatch(startText) ||
      !RegExp(r'^\d{1,4}$').hasMatch(endText)){
    _showError('Range must be 1–4 digit numbers (0000–9999).');
    return;
   }
   carStart=int.parse(startText);
   carEnd=int.parse(endText);
   if(carStart!<0 || carStart!>9999 ||
      carEnd!<0 || carEnd!>9999 ||
      carStart!>carEnd!){
    _showError('Range must be between 0000 and 9999 with start ≤ end.');
    return;
   }
  }

  final List<String> generated=[];
  for(int i=0;i<=9999 && generated.length<50;i++){
   final last4=i.toString().padLeft(4,'0');
   if(!_isWithinCarRange(last4,carStart,carEnd))continue;
   final sum=_digitSum(last4);
   final single=_reduceToSingleDigit(sum);
   if(single==luckyDigit){
    generated.add('${prefix.toUpperCase()} $last4');
   }
  }

  setState((){results=generated;});
 }

 @override
 void dispose(){
  prefixController.dispose();
  rangeStartController.dispose();
  rangeEndController.dispose();
  super.dispose();
 }

 Widget _buildHeader(TextTheme textTheme){
  return Column(
   crossAxisAlignment:CrossAxisAlignment.start,
   children:[
    Row(
     children:[
      Container(
       padding:const EdgeInsets.all(10),
       decoration:BoxDecoration(
        shape:BoxShape.circle,
        gradient:const LinearGradient(
         colors:[Color(0xFF4CAF50),Color(0xFF8BC34A)],
        ),
        boxShadow:[
         BoxShadow(
          color:Colors.greenAccent.withOpacity(0.4),
          blurRadius:16,
          offset:const Offset(0,6),
         ),
        ],
       ),
       child:const Icon(Icons.directions_car,size:24,color:Colors.black),
      ),
      const SizedBox(width:10),
      Expanded(
       child:Column(
        crossAxisAlignment:CrossAxisAlignment.start,
        children:[
         Text('Vehicle number suggestions',style:textTheme.titleLarge),
         const SizedBox(height:4),
         const Text(
          'Use your DOB to shortlist car / bike number options.',
          style:TextStyle(fontSize:12,color:Colors.white60),
         ),
        ],
       ),
      ),
    ],
    ),
    const SizedBox(height:18),
   ],
  );
 }

 Widget _buildDobPicker(){
  return InkWell(
   borderRadius:BorderRadius.circular(18),
   onTap:_pickDob,
   child:Container(
    padding:const EdgeInsets.symmetric(horizontal:16,vertical:14),
    decoration:BoxDecoration(
     borderRadius:BorderRadius.circular(18),
     color:const Color(0xFF161624),
     border:Border.all(color:Colors.white24),
    ),
    child:Row(
     mainAxisAlignment:MainAxisAlignment.spaceBetween,
     children:[
      Column(
       crossAxisAlignment:CrossAxisAlignment.start,
       children:[
        const Text('Date of Birth',
         style:TextStyle(fontSize:12,color:Colors.white54),
        ),
        const SizedBox(height:4),
        Text(
         selectedDob==null
          ?'Tap to pick DOB'
          :'${selectedDob!.day.toString().padLeft(2,'0')}-${selectedDob!.month.toString().padLeft(2,'0')}-${selectedDob!.year}',
         style:const TextStyle(fontSize:15,color:Colors.white),
        ),
       ],
      ),
      Container(
       padding:const EdgeInsets.all(10),
       decoration:BoxDecoration(
        borderRadius:BorderRadius.circular(12),
        color:Colors.greenAccent.withOpacity(0.18),
       ),
       child:const Icon(Icons.calendar_month,color:Colors.lightGreenAccent),
      )
     ],
    ),
   ),
  );
 }

 @override
 Widget build(BuildContext context){
  final textTheme=Theme.of(context).textTheme;
  return Scaffold(
   appBar:AppBar(
    title:const Text('Lucky vehicle numbers'),
   ),
   body:Container(
    decoration:const BoxDecoration(
     gradient:LinearGradient(
      colors:[Color(0xFF050509),Color(0xFF071312),Color(0xFF050509)],
      begin:Alignment.topCenter,
      end:Alignment.bottomCenter,
     ),
    ),
    child:SafeArea(
     child:Padding(
      padding:const EdgeInsets.all(16),
      child:Column(
       crossAxisAlignment:CrossAxisAlignment.start,
       children:[
        _buildHeader(textTheme),
        PrefixInputField(
         controller:prefixController,
         numberType:'Car',
        ),
        const SizedBox(height:12),
        _buildDobPicker(),
        const SizedBox(height:8),
        if(luckyDigit!=null)
         Text(
          'DOB key number: $luckyDigit',
          style:textTheme.bodyMedium,
         ),
        const SizedBox(height:16),
        Container(
         padding:const EdgeInsets.all(12),
         decoration:BoxDecoration(
          borderRadius:BorderRadius.circular(18),
          color:const Color(0xFF151520),
          border:Border.all(color:Colors.white12),
         ),
         child:Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children:[
           Text('Last 4-digit range (optional)',style:textTheme.titleMedium),
           const SizedBox(height:8),
           Row(
            children:[
             Expanded(
              child:TextField(
               controller:rangeStartController,
               keyboardType:TextInputType.number,
               decoration:const InputDecoration(
                labelText:'Start',
                hintText:'e.g. 5891',
               ),
              ),
             ),
             const SizedBox(width:8),
             Expanded(
              child:TextField(
               controller:rangeEndController,
               keyboardType:TextInputType.number,
               decoration:const InputDecoration(
                labelText:'End',
                hintText:'e.g. 5991',
               ),
              ),
             ),
            ],
           ),
           const SizedBox(height:6),
           const Text(
            'If left empty, all 0000–9999 combinations will be checked.',
            style:TextStyle(fontSize:11,color:Colors.white60),
           ),
          ],
         ),
        ),
        const SizedBox(height:16),
        GenerateButton(onPressed:_onGeneratePressed),
        const SizedBox(height:16),
        Expanded(
         child:results.isEmpty
          ?const Center(
           child:Text(
            'Enter prefix, pick DOB and tap Generate to see suggestions.',
            textAlign:TextAlign.center,
            style:TextStyle(color:Colors.white60),
           ),
          )
          :ListView.separated(
           itemCount:results.length,
           separatorBuilder:(context,index)=>const SizedBox(height:8),
           itemBuilder:(context,index){
            final n=results[index];
            final isFancy=_isFancyNumber(n);
            final badge=isFancy?'Fancy & easy to remember':null;
            return ResultCard(
             number:n,
             description:_buildDescription(n),
             badge:badge,
            );
           },
          ),
        ),
       ],
      ),
     ),
    ),
   ),
  );
 }
}
