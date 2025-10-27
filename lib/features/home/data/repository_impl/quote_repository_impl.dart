import 'package:dartz/dartz.dart';
import 'package:practice_riverpod/features/home/data/data_source/remote_data_source.dart';
import 'package:practice_riverpod/features/home/domain/entities/quote.dart';
import 'package:practice_riverpod/features/home/domain/repository/quote_repository.dart';

class QuoteRepositoryImpl extends QuoteRepository {
  final RemoteDataSource remoteDataSource;

  QuoteRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<Fail, Quote>> getRandomQuote() async {
    try {
      final response = await remoteDataSource.getRandomQuote();
      print('fa'+ response.toString());
      return right(response);
    } catch (e) {
      print('fa'+ e.toString());

      return left(Fail('something went wrong'));
    }
  }
}
