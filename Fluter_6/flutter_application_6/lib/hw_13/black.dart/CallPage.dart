import 'package:flutter/material.dart';

class Callpage extends StatelessWidget{
  const Callpage({super.key});
  
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: Text("Звонки"),),
    body: Center(
      child: Text("Список звоков", style: TextStyle(fontSize: 20),),
    ),
  );
  }
  
}