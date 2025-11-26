import 'package:equatable/equatable.dart';

class CardEntity extends Equatable {
  final String title;
  final String subtitle;
  final String amount;
  final String? footerText;
  final FlipperConfigEntity? flipperConfig;
  final String? logoUrl;
  final String? buttonTitle;

  const CardEntity({
    required this.title,
    required this.subtitle,
    required this.amount,
    this.footerText,
    this.flipperConfig,
    this.logoUrl,
    this.buttonTitle,
  });

  @override
  List<Object?> get props => [title, subtitle, amount, footerText, flipperConfig, logoUrl, buttonTitle];
}

class FlipperConfigEntity extends Equatable {
  final List<String> items;
  final int delay;
  final int interval;

  const FlipperConfigEntity({
    required this.items,
    required this.delay,
    required this.interval,
  });

  @override
  List<Object?> get props => [items, delay, interval];
}
