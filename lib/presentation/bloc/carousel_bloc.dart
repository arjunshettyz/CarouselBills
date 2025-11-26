import 'package:flutter_bloc/flutter_bloc.dart';
import 'carousel_event.dart';
import 'carousel_state.dart';
import '../../domain/usecases/get_cards.dart';
import '../../core/usecases/usecase.dart';

class CarouselBloc extends Bloc<CarouselEvent, CarouselState> {
  final GetCards getCards;

  CarouselBloc({required this.getCards}) : super(CarouselInitial()) {
    on<LoadCards>(_onLoadCards);
  }

  Future<void> _onLoadCards(LoadCards event, Emitter<CarouselState> emit) async {
    emit(CarouselLoading());
    final result = await getCards(NoParams());
    result.fold(
      (failure) => emit(const CarouselError('Failed to load cards')),
      (cards) => emit(CarouselLoaded(cards)),
    );
  }
}
