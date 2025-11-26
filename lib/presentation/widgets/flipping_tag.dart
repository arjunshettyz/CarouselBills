import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../domain/entities/card_entity.dart';

class FlippingTag extends StatefulWidget {
  final FlipperConfigEntity config;

  const FlippingTag({super.key, required this.config});

  @override
  State<FlippingTag> createState() => _FlippingTagState();
}

class _FlippingTagState extends State<FlippingTag> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  int _currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);

    _startTimer();
  }

  void _startTimer() {
    if (widget.config.items.length < 2) return;

    _timer = Timer.periodic(Duration(milliseconds: widget.config.interval), (timer) {
      if (mounted) {
        _controller.forward().then((_) {
          setState(() {
            _currentIndex = (_currentIndex + 1) % widget.config.items.length;
          });
          _controller.reset();
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.config.items.isEmpty) return const SizedBox.shrink();

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final angle = _animation.value * pi;
        final isFront = angle < pi / 2;
        final transform = Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..rotateX(angle);

        return Transform(
          transform: transform,
          alignment: Alignment.center,
          child: isFront
              ? _buildTag(widget.config.items[_currentIndex])
              : Transform(
                  transform: Matrix4.identity()..rotateX(pi),
                  alignment: Alignment.center,
                  child: _buildTag(widget.config.items[(_currentIndex + 1) % widget.config.items.length]),
                ),
        );
      },
    );
  }

  Widget _buildTag(String text) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: Color(0xFFE65100), // Burnt orange/red
        letterSpacing: 0.5,
      ),
    );
  }
}
