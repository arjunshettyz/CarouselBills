import 'package:bloc_test/bloc_test.dart';
import 'package:cred_carousel/core/error/failures.dart';
import 'package:cred_carousel/core/usecases/usecase.dart';
import 'package:cred_carousel/domain/entities/card_entity.dart';
import 'package:cred_carousel/domain/usecases/get_cards.dart';
import 'package:cred_carousel/presentation/bloc/carousel_bloc.dart';
import 'package:cred_carousel/presentation/bloc/carousel_event.dart';
import 'package:cred_carousel/presentation/bloc/carousel_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'carousel_bloc_test.mocks.dart';

@GenerateMocks([GetCards])
void main() {
  late CarouselBloc bloc;
  late MockGetCards mockGetCards;

  setUp(() {
    mockGetCards = MockGetCards();
    bloc = CarouselBloc(getCards: mockGetCards);
  });

  final tCards = [
    const CardEntity(title: 'Test', subtitle: 'Sub', amount: '100'),
  ];

  test('initial state should be CarouselInitial', () {
    expect(bloc.state, equals(CarouselInitial()));
  });

  blocTest<CarouselBloc, CarouselState>(
    'emits [CarouselLoading, CarouselLoaded] when data is gotten successfully',
    build: () {
      when(mockGetCards(any)).thenAnswer((_) async => Right(tCards));
      return bloc;
    },
    act: (bloc) => bloc.add(LoadCards()),
    expect: () => [
      CarouselLoading(),
      CarouselLoaded(tCards),
    ],
  );

  blocTest<CarouselBloc, CarouselState>(
    'emits [CarouselLoading, CarouselError] when getting data fails',
    build: () {
      when(mockGetCards(any)).thenAnswer((_) async => Left(ServerFailure()));
      return bloc;
    },
    act: (bloc) => bloc.add(LoadCards()),
    expect: () => [
      CarouselLoading(),
      const CarouselError('Failed to load cards'),
    ],
  );
}
