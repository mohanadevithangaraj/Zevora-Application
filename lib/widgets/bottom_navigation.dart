

// ignore_for_file: prefer_typing_uninitialized_variables, prefer_typing_uninitialized_variables, unnecessary_import

// ignore_for_file: camel_case_types

import 'package:flutter/widgets.dart';
import 'package:fresh_track/screens/cart_shopping.dart';
import 'package:fresh_track/screens/category.dart';
import 'package:fresh_track/screens/order_Screen.dart';
import 'package:fresh_track/screens/profile.dart';
import 'package:fresh_track/screens/shopping_home.dart';
import 'package:material_ui/material_ui.dart';

class bottom_navigation extends StatefulWidget {
   const bottom_navigation({super.key, required this.index});

   final int index;

   @override
   State<bottom_navigation> createState() => _bottom_navigationState();
 }

 class _bottom_navigationState extends State<bottom_navigation> {

   int indexvalue = 0;

   @override
   void initState() {
     super.initState();
     indexvalue = widget.index;
   }

   @override
   Widget build(BuildContext context) {
     return BottomNavigationBar(
       selectedFontSize: 15,
       unselectedFontSize: 10,
       selectedItemColor: Colors.deepOrangeAccent,
       unselectedItemColor: Colors.black,
       useLegacyColorScheme: true,
       showUnselectedLabels: false,
       showSelectedLabels: true,
       type: BottomNavigationBarType.shifting,
       elevation: 50,
       iconSize: 30,
       backgroundColor: Colors.orange,
       selectedIconTheme: IconThemeData(color: Colors.deepOrangeAccent),
       unselectedIconTheme: IconThemeData(color: Colors.black),
       selectedLabelStyle: TextStyle(color: Colors.deepOrangeAccent),
       unselectedLabelStyle: TextStyle(color: Colors.black),
       currentIndex: indexvalue,
       onTap: (index) {
         setState(() {
           indexvalue = index;
         });
         if (index == 0) {
           Navigator.push(
             context,
             MaterialPageRoute(
               builder: (context) => HomeScreen(),
             ),
           );
         } else if (index == 1) {
           Navigator.push(
             context,
             MaterialPageRoute(
               builder: (context) => CategoryScreen(),
             ),
           );
         }
         else if (index == 2) {
           Navigator.push(
             context,
             MaterialPageRoute(
               builder: (context) => CartScreen(),
             ),
           );
         } else if (index == 3) {
           Navigator.push(
             context,
             MaterialPageRoute(
               builder: (context) => OrderScreen(),
             ),
           );
         }
         else if (index == 4) {
           Navigator.push(
             context,
             MaterialPageRoute(
               builder: (context) => profile_Screen(),
             ),
           );
         }

       },
       items: [
         BottomNavigationBarItem(

             icon: Icon(Icons.home),
             label: 'Home'),

         BottomNavigationBarItem(
           tooltip: 'Categories',
           activeIcon: Icon(Icons.category,
             color: Colors.deepOrangeAccent,),
             icon: Icon(Icons.category),
             label: 'Categories'),

         BottomNavigationBarItem(
           tooltip: 'Cart',
           activeIcon: Icon(Icons.shopping_cart,
               color: Colors.deepOrangeAccent,),
             icon: Icon(Icons.shopping_cart),
             label: 'Cart'),

         BottomNavigationBarItem(
           tooltip: 'Orders',
           activeIcon: Icon(Icons.bookmark_border,
             color: Colors.deepOrangeAccent,),
             icon: Icon(Icons.bookmark_border),
             label: 'Orders'),

         BottomNavigationBarItem(
           tooltip: 'Profile',
           activeIcon: Icon(Icons.person,
             color: Colors.deepOrangeAccent,),
             icon: Icon(Icons.person),
             label: 'Profile'),
       ],
     );
   }
 }




