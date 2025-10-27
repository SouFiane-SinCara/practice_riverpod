import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:practice_riverpod/core/di/di.dart';
import 'package:practice_riverpod/features/home/domain/entities/quote.dart';
import 'package:practice_riverpod/features/home/domain/repository/quote_repository.dart';

final quoteProvider = AsyncNotifierProvider(
  () => QuoteNotifier(quoteRepository: sl()),
);

class QuoteNotifier extends AsyncNotifier<Quote?> {
  final QuoteRepository quoteRepository;

  QuoteNotifier({required this.quoteRepository});

  Future<void> getRandomQuote() async {
    state = AsyncLoading();

    final result = await quoteRepository.getRandomQuote();
    print(result);
    result.fold(
      (l) {
        state = AsyncError(l.failure.toString(), StackTrace.current);
      },
      (r) {
        state = AsyncData(r);
      },
    );
  }

  @override
  FutureOr<Quote?> build() {
    return null;
  }
}
