import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/card_entity.dart';
import '../repositories/card_repository.dart';

class GetCards implements UseCase<List<CardEntity>, NoParams> {
  final CardRepository repository;

  GetCards(this.repository);

  @override
  Future<Either<Failure, List<CardEntity>>> call(NoParams params) async {
    return await repository.getCards();
  }
}
