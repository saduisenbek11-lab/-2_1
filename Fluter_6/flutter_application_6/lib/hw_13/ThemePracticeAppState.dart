import 'package:flutter_application_6/hw_13/black.dart/HomeTelegramPage.dart';
import 'package:flutter_application_6/hw_13/black.dart/telegramApp.dart';
import 'package:flutter/material.dart';

class Themepracticeappstate extends State<Telegramapp>{
  ThemeMode thememode = ThemeMode.light;

  void toggleTheme(){
    setState(() {
      thememode=thememode == ThemeMode.light ? ThemeMode.dark:
      ThemeMode.light;
    });
  }
  
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    debugShowCheckedModeBanner: false,
    title: "Theme mode",
    themeMode: thememode,
    theme: ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color.fromARGB(255, 255, 255, 255) ,
      appBarTheme: const AppBarTheme(
        backgroundColor: Color.fromARGB(255, 255, 251, 176),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color.fromARGB(255, 125, 131, 194),
      ),
    ),
    darkTheme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color.fromARGB(255, 28, 36, 81),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color.fromARGB(255, 0, 0, 0),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color.fromARGB(255, 95, 94, 33),
      ),
    ),
    home: Hometelegrampage(
      onToggleTheme: toggleTheme,
      themeMode: thememode,
    ),
   );
  }
}
