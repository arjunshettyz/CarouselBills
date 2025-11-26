import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/card_entity.dart';
import '../../domain/repositories/card_repository.dart';
import '../datasources/remote_data_source.dart';

class CardRepositoryImpl implements CardRepository {
  final RemoteDataSource remoteDataSource;

  CardRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<CardEntity>>> getCards() async {
    try {
      final remoteCards = await remoteDataSource.getCards();
      return Right(remoteCards);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
