import 'package:dartz/dartz.dart';
import 'package:practice_riverpod/features/home/domain/entities/quote.dart';

abstract class QuoteRepository {
  Future<Either<Fail, Quote>> getRandomQuote();
}
