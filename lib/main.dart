import 'package:app_pharmacy/views/home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Projet school',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        //onGenerateRoute: RouteGenerator.generateRoute,
        //initialRoute: '/page1',
        //  home: HomePage(),
        routes: {
          '/': (context) => const HomePage(),
          //'/secondPage': (context) => const SecondPage(),
          //'/thirdPage': (context) => const TroisPage(),
          // '/fourPage':(context) => const FourPage(),
          //'secondndPage':(context) => SecondPage(),
        },
        initialRoute: '/');
  }
}
