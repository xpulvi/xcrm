import 'dart:convert';

import 'package:extended_image/extended_image.dart' as http;
import 'package:flutter/material.dart';
import 'package:xcrm/domain/models/cocktail.dart';

class CocktailRepository {
  static final CocktailRepository _instance = CocktailRepository._internal();
  static final String _baseUrl = 'https://www.thecocktaildb.com/api/json/v1/1/';

  CocktailRepository._internal();

  factory CocktailRepository() => _instance;

  Future<Cocktail?> fetchRandomCocktail() async {
    final url = '${_baseUrl}random.php';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['drinks'] != null && data['drinks'].isNotEmpty) {
          return Cocktail.fromJson(data['drinks'][0]);
        }
      }
    } catch (e) {
      debugPrint('Error fetching cocktail: $e');
    }
    return null;
  }

  Future<List<Cocktail>> fetchRandomCocktailList() async {
    List<Cocktail> cocktails = [];
    //Creo un loop di 10 iterazioni per chiamare l'API 10 volte e farmi dare 10 cocktail diversi
    for (int i = 0; i < 30; i++) {
      final response = await fetchRandomCocktail();
      if (response != null) {
        cocktails.add(response);
      }
    }

    return cocktails;
  }
}
