import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../../../lib/presentation/widgets/carousel_widget.dart';
import '../../../lib/domain/entities/card_entity.dart';
import 'package:network_image_mock/network_image_mock.dart';

void main() {
  final mockCards = List.generate(
    5,
    (index) => CardEntity(
      title: 'Card $index',
      subtitle: 'Subtitle $index',
      amount: '₹100',
      logoUrl: null,
    ),
  );

  testWidgets('CarouselWidget renders correctly with items', (WidgetTester tester) async {
    await mockNetworkImagesFor(() async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CarouselWidget(cards: mockCards),
          ),
        ),
      );

      expect(find.text('UPCOMING BILLS (5)'), findsOneWidget);
      expect(find.byType(Stack), findsOneWidget);
      // Should find multiple CardWidgets (due to stack)
      // We render 5 cards in the stack
      expect(find.text('Card 0'), findsOneWidget); 
    });
  });

  testWidgets('CarouselWidget handles empty list', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CarouselWidget(cards: []),
        ),
      ),
    );

    expect(find.byType(Stack), findsNothing);
    expect(find.byType(SizedBox), findsOneWidget);
  });
}
