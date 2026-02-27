import 'package:flutter/material.dart';

class Contactpage  extends StatelessWidget{
  const Contactpage({super.key});
  
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: Text("Контакты"),),
    body: Center(
      child: Text("Список звонков", style: TextStyle(fontSize: 20),),
    ),
  );
  }
}