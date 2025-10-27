import 'package:get_it/get_it.dart';
import 'package:http/http.dart';
import 'package:practice_riverpod/features/home/data/data_source/remote_data_source.dart';
import 'package:practice_riverpod/features/home/data/repository_impl/quote_repository_impl.dart';
import 'package:practice_riverpod/features/home/domain/repository/quote_repository.dart';
import 'package:practice_riverpod/features/home/presentation/logic/quote_provider.dart';

final sl = GetIt.instance;

void setup() {
  sl
    ..registerLazySingleton<RemoteDataSource>(
      () => RemoteDataSourceImp(client: sl()),
    )
    ..registerLazySingleton<QuoteRepository>(
      () => QuoteRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton(() => Client())
    ..registerFactory(() => QuoteNotifier(quoteRepository: sl()));
}
