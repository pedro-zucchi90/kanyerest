import '../models/quotesModel.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

const baseUrl = 'https://api.kanye.rest/';

class QuoteService {
  Future<QuoteModel> fetchQuote() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      return QuoteModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load quote');
    }
  }
}