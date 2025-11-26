import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'core/usecases/usecase.dart';
import 'data/datasources/remote_data_source.dart';
import 'data/repositories/card_repository_impl.dart';
import 'domain/repositories/card_repository.dart';
import 'domain/usecases/get_cards.dart';
import 'presentation/bloc/carousel_bloc.dart';

final sl = GetIt.instance;

void init() {
  // Bloc
  sl.registerFactory(() => CarouselBloc(getCards: sl()));

  // Use cases
  sl.registerLazySingleton(() => GetCards(sl()));

  // Repository
  sl.registerLazySingleton<CardRepository>(
    () => CardRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<RemoteDataSource>(
    () => RemoteDataSourceImpl(client: sl()),
  );

  // External
  sl.registerLazySingleton(() => http.Client());
}
