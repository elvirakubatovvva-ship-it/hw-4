
import 'package:flutter/material.dart';
import 'designer_card.dart'; 

void main() => runApp(const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NewsScreen(),
    ));

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('мои новости')),
      body: ListView(
        children: const [
          DesignerCard(
            title: 'Озеро',
            subtitle: 'Жемчужина Иссык-куль',
            imageUrl: 'images/ozero.jpg',
          ),
          DesignerCard(
            title: 'Поле',
            subtitle: 'Лето в полях',
            imageUrl: 'images/поле.jpg',
          ),
         DesignerCard(
            title: 'Горы',
            subtitle: 'Джайлоо',
            imageUrl: 'images/горы.jpg',
         ), 
       ],
      ),
    );
  }
}


                 
          

           



