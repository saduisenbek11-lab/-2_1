import 'package:flutter/material.dart';
import 'new_card.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  final List<Map<String, String>> newsData = const [
    {
      'title': 'Будущее Flutter в 2026',
      'subtitle': 'Новые горизонты разработки мобильных приложений.',
      'image': 'https://picsum.photos/seed/flutter/600/400'
    },
    {
      'title': 'Тренды дизайна',
      'subtitle': 'Как градиенты и тени меняют пользовательский опыт.',
      'image': 'https://picsum.photos/seed/design/600/400'
    },
    {
      'title': 'Путешествие в горы',
      'subtitle': 'Лучшие места для отдыха этой весной.',
      'image': 'https://picsum.photos/seed/mountains/600/400'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ваша подборка', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: newsData.length,
        itemBuilder: (context, index) {
          return NewsCard(
            title: newsData[index]['title']!,
            subtitle: newsData[index]['subtitle']!,
            imageUrl: newsData[index]['image']!,
          );
        },
      ),
    );
  }
}
