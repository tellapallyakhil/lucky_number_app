import 'package:flutter/material.dart';

class NumerologyInfo{
 final String colour;
 final String days;
 final String metal;
 final String direction;
 final List<int> luckyNumbers;
 final String planet;
 final String traits;
 final String vehicleHint;
 final String mobileHint;

 const NumerologyInfo({
  required this.colour,
  required this.days,
  required this.metal,
  required this.direction,
  required this.luckyNumbers,
  required this.planet,
  required this.traits,
  required this.vehicleHint,
  required this.mobileHint,
 });

 static NumerologyInfo fromLifePath(int n){
  switch(n){
   case 1:
    return const NumerologyInfo(
     colour:'Red, Orange',
     days:'Sunday',
     metal:'Gold',
     direction:'East',
     luckyNumbers:[1,10,19,28],
     planet:'Sun',
     traits:'Leadership, confidence, initiative. Likes to be first and take decisions.',
     vehicleHint:'Good with strong single numbers like 1, 10, 19, 28 in total or as the last digits.',
     mobileHint:'Numbers that start or end with 1, or whose digit sum is 1, often feel suitable.',
    );
   case 2:
    return const NumerologyInfo(
     colour:'White, Cream',
     days:'Monday',
     metal:'Silver',
     direction:'North-West',
     luckyNumbers:[2,11,20,29],
     planet:'Moon',
     traits:'Calm, soft-spoken, sensitive to people and emotions.',
     vehicleHint:'Smooth and balanced numbers like 2, 11, 20, 29 or repeated 2s work well.',
     mobileHint:'Mobile numbers where the final digit is 2 or total is 2 may feel more comfortable.',
    );
   case 3:
    return const NumerologyInfo(
     colour:'Yellow',
     days:'Thursday',
     metal:'Yellow metal',
     direction:'North-East',
     luckyNumbers:[3,12,21,30],
     planet:'Jupiter',
     traits:'Optimistic, planning-focused, likes growth and learning.',
     vehicleHint:'Combinations with 3, 6, 9 or totals close to 3 and 6 support this DOB.',
     mobileHint:'Mobile numbers with repeating 3 / 6 / 9 or total 3 often match well.',
    );
   case 4:
    return const NumerologyInfo(
     colour:'Blue',
     days:'Saturday',
     metal:'Iron',
     direction:'South-East',
     luckyNumbers:[4,13,22,31],
     planet:'Rahu (North Node)',
     traits:'Practical, hard-working, sometimes unconventional in thinking.',
     vehicleHint:'Patterns like 4, 13, 22, 31 or stable repeated digits are generally preferred.',
     mobileHint:'Avoid too many random jumps in digits. Clean, simple patterns are better.',
    );
   case 5:
    return const NumerologyInfo(
     colour:'Green',
     days:'Wednesday',
     metal:'Bronze',
     direction:'North',
     luckyNumbers:[5,14,23,32],
     planet:'Mercury',
     traits:'Fast, adaptive, communication-oriented, loves changes and networking.',
     vehicleHint:'Numbers with 5 or totals adding to 5, 6 or 9 suit flexible and travel-heavy life.',
     mobileHint:'Good for contact-based work: repeating 5s or easy patterns like 5050, 1515 etc.',
    );
   case 6:
    return const NumerologyInfo(
     colour:'Pink, Light Blue',
     days:'Friday',
     metal:'Copper',
     direction:'South',
     luckyNumbers:[6,15,24,33],
     planet:'Venus',
     traits:'Attracted to comfort, beauty and relationships. Values peace around them.',
     vehicleHint:'Comfortable with 6, 15, 24 or 33 and aesthetic, smooth-looking series.',
     mobileHint:'Nice repeated digits (like 66, 33, 99) and totals adding to 6 can feel lucky.',
    );
   case 7:
    return const NumerologyInfo(
     colour:'Purple',
     days:'Tuesday',
     metal:'Mixed metal',
     direction:'West',
     luckyNumbers:[7,16,25,34],
     planet:'Ketu (South Node)',
     traits:'Deep thinker, introspective, sometimes spiritual or research-focused.',
     vehicleHint:'Prefer calm numbers like 7, 16, 25, 34 with not too flashy patterns.',
     mobileHint:'Subtle but meaningful numbers, no over-crowded repetitions, usually work better.',
    );
   case 8:
    return const NumerologyInfo(
     colour:'Black, Dark Blue',
     days:'Saturday',
     metal:'Iron',
     direction:'South',
     luckyNumbers:[8,17,26,35],
     planet:'Saturn',
     traits:'Disciplined, long-term focused, slowly built success, serious about responsibility.',
     vehicleHint:'Numbers with totals adding to 8 or containing 8 / 17 / 26 are often chosen.',
     mobileHint:'Avoid very chaotic patterns; balanced numbers with some 8 or total 8 can help.',
    );
   case 9:
   default:
    return const NumerologyInfo(
     colour:'Red',
     days:'Tuesday',
     metal:'Red metal',
     direction:'East',
     luckyNumbers:[9,18,27,36],
     planet:'Mars',
     traits:'Energetic, action-driven, strong-willed and sometimes straightforward.',
     vehicleHint:'Dynamic numbers like 9, 18, 27, 36 or patterns with strong last digits are fine.',
     mobileHint:'Mobile numbers with 9, or totals adding to 9, may match your active style.',
    );
  }
 }
}

class NumerologyScreen extends StatefulWidget{
 const NumerologyScreen({super.key});
 @override
 State<NumerologyScreen> createState()=>_NumerologyScreenState();
}

class _NumerologyScreenState extends State<NumerologyScreen>{
 DateTime? selectedDob;
 int? lifePath;
 NumerologyInfo? info;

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

 void _updateFromDob(DateTime dob){
  final dobStr=
   dob.day.toString().padLeft(2,'0')+
   dob.month.toString().padLeft(2,'0')+
   dob.year.toString();
  final sum=_digitSum(dobStr);
  final single=_reduceToSingleDigit(sum);
  setState((){
   selectedDob=dob;
   lifePath=single;
   info=NumerologyInfo.fromLifePath(single);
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
   _updateFromDob(picked);
  }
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
         colors:[Color(0xFF7C4DFF),Color(0xFFE040FB)],
        ),
        boxShadow:[
         BoxShadow(
          color:Colors.purpleAccent.withOpacity(0.4),
          blurRadius:16,
          offset:const Offset(0,6),
         ),
        ],
       ),
       child:const Icon(Icons.auto_awesome,size:26,color:Colors.black),
      ),
      const SizedBox(width:12),
      Expanded(
       child:Column(
        crossAxisAlignment:CrossAxisAlignment.start,
        children:[
         Text('DOB insights overview',style:textTheme.titleLarge),
         const SizedBox(height:4),
         const Text(
          'Extra details based on your date of birth: colours, days, direction and tips.',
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
        const Text(
         'Date of Birth',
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
        color:Colors.purpleAccent.withOpacity(0.18),
       ),
       child:const Icon(Icons.calendar_month,color:Colors.purpleAccent),
      )
     ],
    ),
   ),
  );
 }

 Widget _buildLifePathCard(){
  if(lifePath==null || info==null)return const SizedBox.shrink();
  return Container(
   margin:const EdgeInsets.only(top:18),
   padding:const EdgeInsets.all(16),
   decoration:BoxDecoration(
    borderRadius:BorderRadius.circular(20),
    gradient:const LinearGradient(
     colors:[Color(0xFF1F1F2B),Color(0xFF191927)],
     begin:Alignment.topLeft,
     end:Alignment.bottomRight,
    ),
    border:Border.all(color:Colors.white12),
   ),
   child:Row(
    children:[
     Container(
      width:64,
      height:64,
      decoration:BoxDecoration(
       shape:BoxShape.circle,
       gradient:const LinearGradient(
        colors:[Color(0xFFFFC857),Color(0xFFFFA62B)],
       ),
       boxShadow:[
        BoxShadow(
         color:Colors.amber.withOpacity(0.4),
         blurRadius:18,
         offset:const Offset(0,8),
        ),
       ],
      ),
      child:Center(
       child:Text(
        '$lifePath',
        style:const TextStyle(
         fontSize:26,
         fontWeight:FontWeight.bold,
         color:Colors.black,
        ),
       ),
      ),
     ),
     const SizedBox(width:16),
     Expanded(
      child:Column(
       crossAxisAlignment:CrossAxisAlignment.start,
       children:[
        const Text(
         'Life path number',
         style:TextStyle(
          fontSize:15,
          fontWeight:FontWeight.w600,
          color:Colors.white,
         ),
        ),
        const SizedBox(height:4),
        Text(
         info!.traits,
         style:const TextStyle(fontSize:12,color:Colors.white70),
        ),
       ],
      ),
     ),
    ],
   ),
  );
 }

 Widget _buildInfoGrid(TextTheme textTheme){
  if(info==null)return const SizedBox.shrink();
  final i=info!;
  return Column(
   crossAxisAlignment:CrossAxisAlignment.start,
   children:[
    const SizedBox(height:18),
    Text('Your DOB snapshot',style:textTheme.titleMedium),
    const SizedBox(height:12),
    GridView(
     shrinkWrap:true,
     physics:const NeverScrollableScrollPhysics(),
     gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount:2,
      mainAxisSpacing:10,
      crossAxisSpacing:10,
      childAspectRatio:3.1,
     ),
     children:[
      _miniCard('🎨 Lucky colour',i.colour),
      _miniCard('📅 Lucky days',i.days),
      _miniCard('💍 Lucky metal',i.metal),
      _miniCard('🧭 Direction support',i.direction),
      _miniCard('🪐 Ruling planet',i.planet),
    ],
    ),
    const SizedBox(height:16),
    Text('Lucky numbers',style:textTheme.titleMedium),
    const SizedBox(height:8),
    Wrap(
     spacing:8,
     runSpacing:8,
     children:i.luckyNumbers.map((n)=>Container(
      padding:const EdgeInsets.symmetric(horizontal:12,vertical:6),
      decoration:BoxDecoration(
       borderRadius:BorderRadius.circular(20),
       color:Colors.amber.withOpacity(0.14),
       border:Border.all(color:Colors.amber.withOpacity(0.7)),
      ),
      child:Text(
       '$n',
       style:const TextStyle(
        fontSize:13,
        fontWeight:FontWeight.w600,
        color:Colors.amber,
       ),
      ),
     )).toList(),
    ),
   ],
  );
 }

 Widget _buildTipsSection(TextTheme textTheme){
  if(info==null)return const SizedBox.shrink();
  final i=info!;
  return Column(
   crossAxisAlignment:CrossAxisAlignment.start,
   children:[
    const SizedBox(height:18),
    Text('Suggestions for this DOB',style:textTheme.titleMedium),
    const SizedBox(height:10),
    Container(
     padding:const EdgeInsets.all(14),
     decoration:BoxDecoration(
      borderRadius:BorderRadius.circular(18),
      color:const Color(0xFF181824),
      border:Border.all(color:Colors.white12),
     ),
     child:Column(
      crossAxisAlignment:CrossAxisAlignment.start,
      children:[
       const Text(
        '🚗 Vehicle number guidance',
        style:TextStyle(
         fontSize:13,
         fontWeight:FontWeight.w600,
         color:Colors.white,
        ),
       ),
       const SizedBox(height:6),
       Text(
        i.vehicleHint,
        style:const TextStyle(fontSize:12,color:Colors.white70),
       ),
       const SizedBox(height:12),
       const Text(
        '📱 Mobile number guidance',
        style:TextStyle(
         fontSize:13,
         fontWeight:FontWeight.w600,
         color:Colors.white,
        ),
       ),
       const SizedBox(height:6),
       Text(
        i.mobileHint,
        style:const TextStyle(fontSize:12,color:Colors.white70),
       ),
      ],
     ),
    ),
    const SizedBox(height:16),
    const Text(
     'These tips are simple DOB-based preferences only. You can still choose any number you personally like.',
     style:TextStyle(fontSize:11,color:Colors.white60),
    ),
   ],
  );
 }

 Widget _miniCard(String title,String value){
  return Container(
   padding:const EdgeInsets.symmetric(horizontal:12,vertical:10),
   decoration:BoxDecoration(
    borderRadius:BorderRadius.circular(16),
    color:const Color(0xFF181824),
    border:Border.all(color:Colors.white12),
   ),
   child:Column(
    mainAxisAlignment:MainAxisAlignment.center,
    crossAxisAlignment:CrossAxisAlignment.start,
    children:[
     Text(
      title,
      style:const TextStyle(fontSize:11,color:Colors.white60),
     ),
     const SizedBox(height:4),
     Text(
      value,
      maxLines:2,
      overflow:TextOverflow.ellipsis,
      style:const TextStyle(
       fontSize:13,
       fontWeight:FontWeight.w600,
       color:Colors.white,
      ),
     ),
    ],
   ),
  );
 }

 @override
 Widget build(BuildContext context){
  final textTheme=Theme.of(context).textTheme;
  return Scaffold(
   appBar:AppBar(
    title:const Text('DOB insights'),
   ),
   body:Container(
    decoration:const BoxDecoration(
     gradient:LinearGradient(
      colors:[Color(0xFF050509),Color(0xFF0E0F1C),Color(0xFF050509)],
      begin:Alignment.topCenter,
      end:Alignment.bottomCenter,
     ),
    ),
    child:SafeArea(
     child:Padding(
      padding:const EdgeInsets.all(16),
      child:Column(
       children:[
        _buildHeader(textTheme),
        _buildDobPicker(),
        const SizedBox(height:8),
        Expanded(
         child:lifePath==null
          ?const Center(
           child:Text(
            'Pick your Date of Birth to see detailed insights based on it.',
            textAlign:TextAlign.center,
            style:TextStyle(color:Colors.white60),
           ),
          )
          :SingleChildScrollView(
           child:Column(
            crossAxisAlignment:CrossAxisAlignment.start,
            children:[
             _buildLifePathCard(),
             _buildInfoGrid(textTheme),
             _buildTipsSection(textTheme),
            ],
           ),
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
