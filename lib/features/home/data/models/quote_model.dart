import 'package:practice_riverpod/features/home/domain/entities/quote.dart';

class QuoteModel extends Quote {
  QuoteModel({
    required super.id,
    required super.content,
    required super.author,
  });
  factory QuoteModel.fromJson(Map json) {
    return QuoteModel(
      id: json['id'],
      content: json['quote'],
      author: json['author'],
    );
  }
}
