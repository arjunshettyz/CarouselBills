import 'package:flutter/material.dart';
import '../../domain/entities/card_entity.dart';
import '../widgets/card_widget.dart';

class AllCardsPage extends StatelessWidget {
  final List<CardEntity> cards;

  const AllCardsPage({super.key, required this.cards});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), 
      appBar: AppBar(
        title: const Text(
          'All Bills',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        itemCount: cards.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12.0),
        itemBuilder: (context, index) {
          return CardWidget(card: cards[index]);
        },
      ),
    );
  }
}
