import 'dart:convert';

import 'package:practice_riverpod/features/home/data/models/quote_model.dart';
import 'package:practice_riverpod/features/home/domain/entities/quote.dart';
import 'package:http/http.dart' as http;

abstract class RemoteDataSource {
  Future<Quote> getRandomQuote();
}

class RemoteDataSourceImp extends RemoteDataSource {
  final http.Client client;

  RemoteDataSourceImp({required this.client});
  @override
  Future<Quote> getRandomQuote() async {
    final response = await client.get(
      Uri.parse("https://dummyjson.com/quotes/random"),
    );
    if (response.statusCode == 200) {
      print(response.body);
      return QuoteModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception();
    }
  }
}
