import '../../domain/entities/card_entity.dart';

class CardModel extends CardEntity {
  const CardModel({
    required super.title,
    required super.subtitle,
    required super.amount,
    super.footerText,
    super.flipperConfig,
    super.logoUrl,
    super.buttonTitle,
  });

  factory CardModel.fromJson(Map<String, dynamic> json) {
    final body = json['template_properties']['body'];
    final ctas = json['template_properties']['ctas'];

    return CardModel(
      title: body['title'] ?? '',
      subtitle: body['sub_title'] ?? '',
      amount: body['payment_amount'] ?? '',
      footerText: body['footer_text'],
      flipperConfig: body['flipper_config'] != null
          ? FlipperConfigModel.fromJson(body['flipper_config'])
          : null,
      logoUrl: body['logo']?['url'],
      buttonTitle: ctas?['primary']?['title'],
    );
  }
}

class FlipperConfigModel extends FlipperConfigEntity {
  const FlipperConfigModel({
    required super.items,
    required super.delay,
    required super.interval,
  });

  factory FlipperConfigModel.fromJson(Map<String, dynamic> json) {
    return FlipperConfigModel(
      items: (json['items'] as List?)?.map((e) => e['text'] as String).toList() ?? [],
      delay: json['flip_delay'] ?? 0,
      interval: json['flip_delay'] ?? 2000, 
    );
  }
}
