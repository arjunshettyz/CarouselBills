import 'package:flutter/material.dart';
import '../../domain/entities/card_entity.dart';
import 'card_widget.dart';
import '../pages/all_cards_page.dart';

class CarouselWidget extends StatefulWidget {
  final List<CardEntity> cards;

  const CarouselWidget({super.key, required this.cards});

  @override
  State<CarouselWidget> createState() => _CarouselWidgetState();
}

class _CarouselWidgetState extends State<CarouselWidget> {
  int _currentIndex = 0;
  double _dragOffset = 0.0;

  static const double _cardHeight = 130.0;
  static const double _stackOffset = 15.0;
  static const double _swipeThreshold = 100.0;
  static const double _velocityThreshold = 500.0;

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    setState(() {
      _dragOffset += details.delta.dy;
    });
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    if (_dragOffset.abs() > _swipeThreshold || details.primaryVelocity!.abs() > _velocityThreshold) {
      if (_dragOffset < 0) {
        _animateToNext();
      } else {
        _animateToPrevious();
      }
    } else {
      setState(() {
        _dragOffset = 0.0;
      });
    }
  }

  void _animateToNext() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % widget.cards.length;
      _dragOffset = 0.0;
    });
  }

  void _animateToPrevious() {
    setState(() {
      _currentIndex = (_currentIndex - 1 + widget.cards.length) % widget.cards.length;
      _dragOffset = 0.0;
    });
  }

  List<Widget> _buildCards() {
    final int totalCards = widget.cards.length;
    if (totalCards == 0) return [];

    List<int> drawIndices = [3, 2, 1, 0];

    if (totalCards == 1) {
      drawIndices = [0];
    } else if (_dragOffset < 0) {
      drawIndices = [0, 3, 2, 1];
    } else if (_dragOffset > 0) {
      drawIndices = [-1, 3, 2, 1, 0];
    }

    return drawIndices.map((i) {
      final int index = (totalCards > 0) ? (_currentIndex + i + totalCards * 100) % totalCards : 0;
      final CardEntity card = widget.cards[index];

      const double topPos = 0.0;
      const double bottomPos = _cardHeight;

      double yOffset = 0.0;
      double scale = 1.0;

      // Base State
      if (i == 0 || i == -1) {
        yOffset = topPos;
      } else if (i == 1) {
        yOffset = bottomPos;
      } else {
        yOffset = bottomPos + ((i - 1) * _stackOffset);
        scale = 1.0 - ((i - 1) * 0.05);
      }

      // Drag Logic
      final double dragPercent = (_dragOffset.abs() / 150.0).clamp(0.0, 1.0);

      if (_dragOffset < 0) {
        // Swipe UP
        if (i == 0) {
          yOffset = topPos + (20.0 * dragPercent);
          scale = 1.0 - (0.1 * dragPercent);
        } else if (i == 1) {
          yOffset = bottomPos - ((bottomPos - topPos) * dragPercent);
        } else if (i >= 2) {
          double startY = bottomPos + ((i - 1) * _stackOffset);
          double endY = (i == 2) ? bottomPos : bottomPos + ((i - 2) * _stackOffset);
          yOffset = startY - ((startY - endY) * dragPercent);

          double startScale = 1.0 - ((i - 1) * 0.05);
          double endScale = 1.0 - ((i - 2) * 0.05);
          scale = startScale + ((endScale - startScale) * dragPercent);
        }
      } else if (_dragOffset > 0) {
        // Swipe DOWN
        if (i == -1) {
          yOffset = topPos + (20.0 * (1.0 - dragPercent));
          scale = 1.0 - (0.1 * (1.0 - dragPercent));
        } else if (i == 0) {
          yOffset = topPos + ((bottomPos - topPos) * dragPercent);
        } else if (i == 1) {
          yOffset = bottomPos + (_stackOffset * dragPercent);
          scale = 1.0 - (0.05 * dragPercent);
        } else if (i >= 2) {
          double startY = bottomPos + ((i - 1) * _stackOffset);
          double endY = bottomPos + (i * _stackOffset);
          yOffset = startY + ((endY - startY) * dragPercent);

          double startScale = 1.0 - ((i - 1) * 0.05);
          double endScale = 1.0 - (i * 0.05);
          scale = startScale + ((endScale - startScale) * dragPercent);
        }
      }

      return Positioned(
        key: ValueKey('${card.title}_$index'), // Unique Key for performance
        top: yOffset,
        left: 0,
        right: 0,
        child: Transform.scale(
          scale: scale,
          alignment: Alignment.center,
          child: CardWidget(card: card),
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.cards.isEmpty) return const SizedBox.shrink();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'UPCOMING BILLS (${widget.cards.length})',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                  letterSpacing: 1.2,
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AllCardsPage(cards: widget.cards),
                  ),
                ),
                child: const Text(
                  'view all >',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onVerticalDragStart: widget.cards.length > 1 ? (_) {} : null,
          onVerticalDragUpdate: widget.cards.length > 1 ? _onVerticalDragUpdate : null,
          onVerticalDragEnd: widget.cards.length > 1 ? _onVerticalDragEnd : null,
          child: SizedBox(
            height: 340,
            child: Stack(
              alignment: Alignment.topCenter,
              children: _buildCards(),
            ),
          ),
        ),
      ],
    );
  }
}

