import 'package:flutter/material.dart';
import 'package:flutter_application_4/Hw_5/new_screen.dart';


void main () => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Дизайнерские новости',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA), 
      ),
      home: const NewsScreen()
    );
  }
}
