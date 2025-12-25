import 'package:flutter/material.dart';
import '../models/kemeja.dart';
import '../services/database_service.dart';

class KemejaProvider with ChangeNotifier {
  final DatabaseService _dbService = DatabaseService.instance;

  List<Kemeja> _kemejaFromDb = [];
  List<Kemeja> _allKemeja = [];

  bool _isLoading = false;
  String _errorMessage = '';
  String _searchQuery = '';

  // Getters
  List<Kemeja> get allKemeja => _searchQuery.isEmpty
      ? _allKemeja
      : _allKemeja.where((k) =>
  k.nama.toLowerCase().contains(_searchQuery.toLowerCase()) ||
      k.deskripsi.toLowerCase().contains(_searchQuery.toLowerCase())
  ).toList();

  List<Kemeja> get kemejaFromApi => []; // Kosongkan karena tidak pakai API
  List<Kemeja> get kemejaFromDb => _kemejaFromDb;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;

  // Set search query
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Load all data - HANYA DARI DATABASE
  Future<void> loadAllData() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      // Hanya load dari Database
      await loadFromDatabase();

      // Semua data dari database
      _allKemeja = [..._kemejaFromDb];

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load from Database
  Future<void> loadFromDatabase() async {
    try {
      _kemejaFromDb = await _dbService.getAllKemeja();
      debugPrint('Loaded ${_kemejaFromDb.length} items from Database');
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load from database: $e';
      debugPrint('Database Error: $e');
      notifyListeners();
    }
  }

  // Create
  Future<bool> addKemeja(Kemeja kemeja) async {
    try {
      await _dbService.createKemeja(kemeja);
      await loadAllData();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to add: $e';
      debugPrint('Add Error: $e');
      notifyListeners();
      return false;
    }
  }

  // Update
  Future<bool> updateKemeja(Kemeja kemeja) async {
    try {
      await _dbService.updateKemeja(kemeja);
      await loadAllData();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to update: $e';
      debugPrint('Update Error: $e');
      notifyListeners();
      return false;
    }
  }

  // Delete
  Future<bool> deleteKemeja(int id) async {
    try {
      await _dbService.deleteKemeja(id);
      await loadAllData();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to delete: $e';
      debugPrint('Delete Error: $e');
      notifyListeners();
      return false;
    }
  }

  // Refresh
  Future<void> refresh() async {
    await loadAllData();
  }
}