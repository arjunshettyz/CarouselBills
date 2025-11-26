import 'package:equatable/equatable.dart';
import '../../domain/entities/card_entity.dart';

abstract class CarouselState extends Equatable {
  const CarouselState();
  
  @override
  List<Object> get props => [];
}

class CarouselInitial extends CarouselState {}

class CarouselLoading extends CarouselState {}

class CarouselLoaded extends CarouselState {
  final List<CardEntity> cards;

  const CarouselLoaded(this.cards);

  @override
  List<Object> get props => [cards];
}

class CarouselError extends CarouselState {
  final String message;

  const CarouselError(this.message);

  @override
  List<Object> get props => [message];
}
