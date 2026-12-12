// ignore_for_file: camel_case_types

// ignore_for_file: deprecated_member_use

// ignore_for_file: avoid_unnecessary_containers



// ignore_for_file: unnecessary_import

// ignore_for_file: file_names

import 'package:flutter/widgets.dart';
import 'package:fresh_track/screens/login_Signin_Screen.dart';
import 'package:material_ui/material_ui.dart';

class vega extends StatelessWidget {
  const vega({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.orange,),
      home: home_Screen(),
    );
  }
}

class home_Screen extends StatefulWidget {
  const home_Screen({super.key});

  @override
  State<home_Screen> createState() => _home_ScreenState();
}

class _home_ScreenState extends State<home_Screen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: Colors.deepOrangeAccent,

        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Container(
                  color: Colors.orangeAccent.shade700,
                  width:300,
                  height: 400,
                  child: Image.asset(
                    fit: BoxFit.cover,
                      width: 100,
                      height: 100,
                      'assets/zevora_icon.jpeg'),
                ),
              ),

              SizedBox(height: 50,),
              Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('   Freshness at\nYour Fingertips',
                        style: TextStyle(
                          color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold),),
                  ],
                ),
              ),
              SizedBox(height: 20,),
                Text('Tap to get the best picks,delivered fast to your \n       '
                    'door not fuss all fresh always ready.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                  fontWeight: FontWeight.normal),),

             SizedBox(height: 130,),
              Container(
                width: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                ),
                child: TextButton(
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(
                        builder: (context)=>login_Screen()));},
                  style: ButtonStyle(
                    minimumSize: MaterialStateProperty.all(Size(200, 50)),
                    backgroundColor: MaterialStateProperty.all(Colors.green),
                    shape: MaterialStateProperty.all(
                        RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(80))),
                  ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.lock,
                          size: 30,
                          color: Colors.white,),

                        SizedBox(width: 20,),
                        Text('Get Started',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),),

                        SizedBox(width: 20,),
                        Icon(
                          Icons.double_arrow,
                          size: 30,
                          color: Colors.white,),
                      ],
                    ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
