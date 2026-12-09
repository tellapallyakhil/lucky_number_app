import 'package:flutter/material.dart';
import 'numerology_screen.dart';
import 'vehicle_lucky_screen.dart';
import 'mobile_lucky_screen.dart';

class RootScreen extends StatefulWidget{
 const RootScreen({super.key});
 @override
 State<RootScreen> createState()=>_RootScreenState();
}

class _RootScreenState extends State<RootScreen>{
 int _currentIndex=0;

 final List<Widget> _screens=const[
  NumerologyScreen(),
  VehicleLuckyScreen(),
  MobileLuckyScreen(),
 ];

 @override
 Widget build(BuildContext context){
  return Scaffold(
   body:_screens[_currentIndex],
   bottomNavigationBar:BottomNavigationBar(
    currentIndex:_currentIndex,
    onTap:(index){
     setState(()=>_currentIndex=index);
    },
    items:const[
     BottomNavigationBarItem(
      icon:Icon(Icons.auto_awesome),
      label:'Numerology',
     ),
     BottomNavigationBarItem(
      icon:Icon(Icons.directions_car),
      label:'Vehicle',
     ),
     BottomNavigationBarItem(
      icon:Icon(Icons.phone_android),
      label:'Mobile',
     ),
    ],
   ),
  );
 }
}
