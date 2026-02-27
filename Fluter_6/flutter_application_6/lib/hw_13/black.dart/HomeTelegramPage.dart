import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_6/hw_13/AppDrawer.dart';

class Hometelegrampage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const Hometelegrampage({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  State<Hometelegrampage> createState() => _HometelegrampageState();
}

class _HometelegrampageState extends State<Hometelegrampage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      _buildChatList(),
      const Center(child: Text("Звонки")),
      const Center(child: Text("Контакты")),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Телеграм"),
      ),
      drawer: const Appdrawer(), 
      body: _pages[_selectedIndex],
      
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Чаты"),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: "Звонки"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Контакты"),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: widget.onToggleTheme,
        child: Icon(
          widget.themeMode == ThemeMode.light ? Icons.dark_mode : Icons.light_mode,
        ),
      ),
    );
  }

  final List<String> _randomNames = [
    "Алеша Попович", "Мария", "Илон Маск", "Илья Муромец", "Мэрлин Монро", 
    "Эпштейн", "Добрыня Никитич", "Будда", "Павел Дуров", "Даниель","Майкл Джексон","Наруто"
  ];
  
  final List<String>  _randomMessages = [
    "Привет! Как дела?", "Скинь файл, пожалуйста!", "Как тебе фильм?", 
    "😂", "Где ты?", "Окей, договорились", "Встреча в 21:00", "С днем рождения!" ,"А почему именно в это время ?","Извини,я не смогу в это время"
  ];

  Widget _buildChatList() {
    final random = Random();

    return ListView.separated(
      itemCount: 7, 
      separatorBuilder: (context, index) => const Divider(indent: 70, height: 1),
      itemBuilder: (context, index) {
        
      
        
        String time = "${random.nextInt(24).toString().padLeft(2, '0')}:${random.nextInt(60).toString().padLeft(2, '0')}";
        String name = _randomNames[random.nextInt(_randomNames.length)];
        String message = _randomMessages[random.nextInt(_randomMessages.length)];

        return ListTile(
    leading: CircleAvatar(
      backgroundColor: Colors.primaries[random.nextInt(Colors.primaries.length)],
      child: Text(name[0], style: const TextStyle(color: Colors.white)),
    ),
    title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
    subtitle: Text(message, maxLines: 1, overflow: TextOverflow.ellipsis),
    trailing: Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
    );

      },
    );
  }
}

