import 'package:flutter/material.dart';
import 'StateApp.dart';

class StatescreenState extends State<Statescreen> {

  final TextEditingController firstController = TextEditingController();
  
  String name = ""; 
  bool isSent = false;
  String message = "";
  Color textColor = Colors.white;

  void onSend() {
    setState(() {
      if (name.isEmpty) {
        message = "Ошибка: имя не должно быть пустым";
        textColor = Colors.red;
        isSent = false;
      } else {
        message = "Отправлено! Спасибо, $name";
        textColor = Colors.green;
        isSent = true;
        firstController.clear(); 
        name = ""; 
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 28, 81, 30),
        title: const Text("Обратная связь"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Напишите нам", style: TextStyle(color: Colors.white, fontSize: 20)),
            const SizedBox(height: 10),
            TextField(
              controller: firstController,
              onChanged: (value) {
                name = value; 
              },
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "Введите ваше имя",
                labelStyle: TextStyle(color: Colors.white70),
                enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onSend,
              child: const Text("Отправить"),
            ),
            const SizedBox(height: 20),
            Text(message, style: TextStyle(color: textColor, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}