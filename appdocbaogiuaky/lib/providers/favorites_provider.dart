import 'package:flutter/material.dart';
import '../models/news_article.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<NewsArticle> _favorites = [];

  List<NewsArticle> get favorites => List.unmodifiable(_favorites);

  bool isFavorite(int articleId) {
    return _favorites.any((article) => article.id == articleId);
  }

  void toggleFavorite(NewsArticle article) {
    if (isFavorite(article.id)) {
      _favorites.removeWhere((item) => item.id == article.id);
    } else {
      _favorites.add(article);
    }
    notifyListeners();
  }
}