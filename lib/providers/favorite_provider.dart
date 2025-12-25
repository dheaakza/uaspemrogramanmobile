import 'package:flutter/material.dart';
import '../models/kemeja.dart';
import '../services/database_service.dart';

class FavoriteProvider with ChangeNotifier {
  final DatabaseService _dbService = DatabaseService.instance;

  List<Kemeja> _favorites = [];
  bool _isLoading = false;

  List<Kemeja> get favorites => _favorites;
  bool get isLoading => _isLoading;
  int get favoritesCount => _favorites.length;

  // Load favorites
  Future<void> loadFavorites() async {
    _isLoading = true;
    notifyListeners();

    try {
      _favorites = await _dbService.getAllFavorites();
    } catch (e) {
      debugPrint('Error loading favorites: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  // Check if favorite
  Future<bool> isFavorite(int? id) async {
    return await _dbService.isFavorite(id);
  }

  // Toggle favorite
  Future<void> toggleFavorite(Kemeja kemeja) async {
    final isFav = await isFavorite(kemeja.id);

    if (isFav) {
      await _dbService.removeFromFavorites(kemeja.id!);
    } else {
      await _dbService.addToFavorites(kemeja);
    }

    await loadFavorites();
  }

  // Remove from favorites
  Future<void> removeFromFavorites(int id) async {
    await _dbService.removeFromFavorites(id);
    await loadFavorites();
  }
}