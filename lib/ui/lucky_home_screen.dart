import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/number_type_toggle.dart';
import '../widgets/prefix_input_field.dart';
import '../widgets/generate_button.dart';
import '../widgets/result_card.dart';

class LuckyHomeScreen extends StatefulWidget{
 const LuckyHomeScreen({super.key});
 @override
 State<LuckyHomeScreen> createState()=>_LuckyHomeScreenState();
}

class _LuckyHomeScreenState extends State<LuckyHomeScreen>{
 String numberType='Car'; // 'Car' or 'Mobile'
 final TextEditingController prefixController=TextEditingController();

 // range inputs
 final TextEditingController rangeStartController=TextEditingController();
 final TextEditingController rangeEndController=TextEditingController();

 DateTime? selectedDob;
 int? luckyDigit; // single digit from DOB
 List<String> results=[];

 // -------- helpers --------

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
  final String dobStr=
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

 String _buildDescription(String number){
  if(numberType=='Car'){
   final match=RegExp(r'(\d{4})$').firstMatch(number);
   if(match!=null){
    final last4=match.group(1)!;
    final sum=_digitSum(last4);
    final reduced=_reduceToSingleDigit(sum);
    return 'Last 4 digits: $last4 → sum $sum → $reduced';
   }
   return 'Last 4 digits will be used for luck calculation.';
  }else{
   final onlyDigits=number.replaceAll(RegExp(r'\D'),'');
   final sum=_digitSum(onlyDigits);
   final reduced=_reduceToSingleDigit(sum);
   return 'Digit sum: $sum → $reduced';
  }
 }

 bool _isWithinCarRange(String last4,int? start,int? end){
  if(start==null||end==null)return true; // no range set
  final value=int.parse(last4);
  return value>=start && value<=end;
 }

 bool _isWithinMobileRange(String full10,int? start,int? end){
  if(start==null||end==null)return true; // no range set
  final value=int.parse(full10);
  return value>=start && value<=end;
 }

 void _showError(String msg){
  ScaffoldMessenger.of(context).showSnackBar(
   SnackBar(content:Text('$msg  Please re-enter the details.')),
  );
 }

 // -------- main action --------

 void onGeneratePressed(){
  FocusScope.of(context).unfocus();
  final prefix=prefixController.text.trim();

  if(prefix.isEmpty){
   _showError('Please enter series / prefix.');
   return;
  }
  if(luckyDigit==null){
   _showError('Please select your Date of Birth.');
   return;
  }

  // ----- read optional range -----
  final startText=rangeStartController.text.trim();
  final endText=rangeEndController.text.trim();

  int? carStart,carEnd;
  int? mobileStart,mobileEnd;

  if(startText.isNotEmpty || endText.isNotEmpty){
   if(startText.isEmpty || endText.isEmpty){
    _showError('Both start and end of range are required.');
    return;
   }

   // Car: range = last 4 digits (0000–9999)
   if(numberType=='Car'){
    if(!RegExp(r'^\d{1,4}$').hasMatch(startText) ||
       !RegExp(r'^\d{1,4}$').hasMatch(endText)){
     _showError('Car range must be 1–4 digit numbers (0000–9999).');
     return;
    }
    carStart=int.parse(startText);
    carEnd=int.parse(endText);
    if(carStart!<0 || carStart!>9999 ||
       carEnd!<0 || carEnd!>9999 ||
       carStart!>carEnd!){
     _showError('Car range must be between 0000 and 9999 with start ≤ end.');
     return;
    }
   }else{
    // Mobile: full 10-digit range
    if(!RegExp(r'^\d{10}$').hasMatch(startText) ||
       !RegExp(r'^\d{10}$').hasMatch(endText)){
     _showError('Mobile range must be exact 10-digit numbers.');
     return;
    }
    mobileStart=int.parse(startText);
    mobileEnd=int.parse(endText);
    if(mobileStart!>mobileEnd!){
     _showError('Mobile range start must be ≤ end.');
     return;
    }
   }
  }

  final List<String> generated=[];

  if(numberType=='Car'){
   // generate last-4 series 0000–9999, apply 4-digit range
   for(int i=0;i<=9999 && generated.length<30;i++){
    final last4=i.toString().padLeft(4,'0');
    if(!_isWithinCarRange(last4,carStart,carEnd))continue;

    final sum=_digitSum(last4);
    final single=_reduceToSingleDigit(sum);
    if(single==luckyDigit){
     generated.add('${prefix.toUpperCase()} $last4');
    }
   }
  }else{
   // Mobile: full 10 digits considered for luck.
   // Prefix is numeric part at start.
   final digitsPrefix=prefix.replaceAll(RegExp(r'\D'),'');
   final needed=10-digitsPrefix.length;
   if(needed<=0){
    _showError('Prefix too long for a 10-digit mobile number.');
    return;
   }

   final int limit=pow(10,needed).toInt();

   for(int i=0;i<limit && generated.length<30;i++){
    final suffix=i.toString().padLeft(needed,'0');
    final mobile=digitsPrefix+suffix; // full 10-digit candidate

    if(!_isWithinMobileRange(mobile,mobileStart,mobileEnd))continue;

    final sum=_digitSum(mobile);
    final single=_reduceToSingleDigit(sum);
    if(single==luckyDigit){
     generated.add(mobile);
    }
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

 @override
 Widget build(BuildContext context){
  final textTheme=Theme.of(context).textTheme;
  final bool isCar=numberType=='Car';

  String heading='Find your lucky ${numberType.toLowerCase()} number 🍀';
  if(luckyDigit!=null){
   heading+='  (Lucky number: $luckyDigit)';
  }

  final String rangeTitle=isCar
   ?'Last 4-digit range (optional)'
   :'10-digit range (optional)';
  final String startHint=isCar
   ?'e.g. 5891'
   :'e.g. 9700000000';
  final String endHint=isCar
   ?'e.g. 5991'
   :'e.g. 9799999999';
  final String rangeHelp=isCar
   ?'If empty, app will search all 0000–9999 last four combinations.'
   :'If empty, app will search all 10-digit numbers for this prefix.';

  return Scaffold(
   appBar:AppBar(
    centerTitle:true,
    title:const Text('Lucky Number Generator'),
   ),
   body:Padding(
    padding:const EdgeInsets.all(16),
    child:Column(
     crossAxisAlignment:CrossAxisAlignment.start,
     children:[
      Text(heading,style:textTheme.titleLarge),
      const SizedBox(height:16),
      NumberTypeToggle(
       currentType:numberType,
       onChanged:(value){
        setState((){
         numberType=value;
         results=[];
         rangeStartController.clear();
         rangeEndController.clear();
        });
       },
      ),
      const SizedBox(height:16),
      PrefixInputField(
       controller:prefixController,
       numberType:numberType,
      ),
      const SizedBox(height:16),
      InkWell(
       onTap:_pickDob,
       child:InputDecorator(
        decoration:const InputDecoration(
         labelText:'Select your Date of Birth',
         hintText:'Tap to choose DOB',
        ),
        child:Row(
         mainAxisAlignment:MainAxisAlignment.spaceBetween,
         children:[
          Text(
           selectedDob==null
            ?'Tap to pick DOB'
            :'${selectedDob!.day.toString().padLeft(2,'0')}-${selectedDob!.month.toString().padLeft(2,'0')}-${selectedDob!.year}',
          ),
          const Icon(Icons.calendar_month),
         ],
        ),
       ),
      ),
      const SizedBox(height:8),
      if(luckyDigit!=null)
       Text(
        'Your lucky number from DOB is: $luckyDigit',
        style:textTheme.bodyMedium,
       ),
      const SizedBox(height:16),

      // ----- RANGE UI -----
      Text(rangeTitle,style:textTheme.titleMedium),
      const SizedBox(height:8),
      Row(
       children:[
        Expanded(
         child:TextField(
          controller:rangeStartController,
          keyboardType:TextInputType.number,
          decoration:InputDecoration(
           labelText:'Start',
           hintText:startHint,
          ),
         ),
        ),
        const SizedBox(width:8),
        Expanded(
         child:TextField(
          controller:rangeEndController,
          keyboardType:TextInputType.number,
          decoration:InputDecoration(
           labelText:'End',
           hintText:endHint,
          ),
         ),
        ),
       ],
      ),
      const SizedBox(height:8),
      Text(
       rangeHelp,
       style:const TextStyle(fontSize:11),
      ),
      const SizedBox(height:16),

      GenerateButton(onPressed:onGeneratePressed),
      const SizedBox(height:16),
      Expanded(
       child:results.isEmpty
        ?const Center(
         child:Text('Enter prefix, choose DOB (and optional range), then tap Generate.'),
        )
        :ListView.separated(
         itemCount:results.length,
         separatorBuilder:(context,index)=>const SizedBox(height:8),
         itemBuilder:(context,index){
          final n=results[index];
          return ResultCard(
           number:n,
           description:_buildDescription(n),
          );
         },
        ),
      ),
     ],
    ),
   ),
  );
 }
}
