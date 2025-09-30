class QuoteModel{
  final String Quote;

  QuoteModel({required this.Quote});

  factory QuoteModel.fromJson(Map<String, dynamic> json){
    return QuoteModel(
      Quote: json['quote'] as String,
    );
  }
}