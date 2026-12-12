// ignore_for_file: deprecated_member_use

// ignore_for_file: unused_import

import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart' hide Colors;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fresh_track/blocs/cart/cart_bloc.dart' show CartBloc;
import 'package:fresh_track/blocs/category/category_bloc.dart';
import 'package:fresh_track/blocs/order/order_bloc.dart';
import 'package:fresh_track/blocs/prodcut/product_bloc.dart';
import 'package:fresh_track/firebase_options.dart';
import 'package:fresh_track/screens/home_Screen.dart';
import 'package:fresh_track/screens/login_Signin_Screen.dart';
import 'package:fresh_track/screens/shopping_home.dart';
import 'package:material_ui/material_ui.dart' hide MaterialApp, CircularProgressIndicator, Scaffold;
import 'package:page_transition/page_transition.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return
    MultiBlocProvider(
       providers: [
         BlocProvider(create: (context) => CategoryBloc()),
         BlocProvider(create: (context) => ProductBloc()),
          BlocProvider(create: (context) => CartBloc()),
          BlocProvider(create: (context) => OrderBloc()),
       ],

       child: MaterialApp(
      debugShowCheckedModeBanner: false,

      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        // GlobalWidgetsLocalizations.delegate,
        // GlobalCupertinoLocalizations.delegate,
      ],

      supportedLocales: const [
        Locale('en'),
        Locale('ta'),
      ],
         home: StreamBuilder<User?>(
           stream: FirebaseAuth.instance.authStateChanges(),
           builder: (context, snapshot) {
             // Firebase check செய்யும் வரை loading spinner காட்டும்
             if (snapshot.connectionState == ConnectionState.waiting) {
               return Scaffold(
                 body: Center(
                   child: CircularProgressIndicator(
                       color: Colors.deepOrangeAccent,),
                 ),
               );
             }

             // User ஏற்கனவே login செய்திருந்தால் HomeScreen-க்கு செல்லும்
             if (snapshot.hasData && snapshot.data != null) {
               return const HomeScreen();
             }

             // Login செய்யவில்லை என்றால் login_Screen காட்டும்
             return const login_Screen();
           },
         ),
           )
       );
    }
}



