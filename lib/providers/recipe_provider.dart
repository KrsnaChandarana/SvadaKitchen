import 'dart:convert';
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/recipe_model.dart';

class RecipeProvider extends ChangeNotifier {
  final DatabaseReference _db = FirebaseDatabase.instance.ref();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  List<Recipe> _allRecipes = [];
  List<Recipe> get allRecipes => _allRecipes;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;
  set searchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  String _selectedCategory = 'All';
  String get selectedCategory => _selectedCategory;
  set selectedCategory(String value) {
    _selectedCategory = value;
    notifyListeners();
  }

  Future<void> fetchRecipes() async {
    final snapshot = await _db.child('recipes').get();
    if (!snapshot.exists) {
      _allRecipes = [];
      notifyListeners();
      return;
    }

    final Map data = snapshot.value as Map;
    final List<Recipe> parsed = [];
    data.forEach((category, catVal) {
      if (catVal is Map) {
        catVal.forEach((id, val) {
          if (val is Map) {
            parsed.add(Recipe.fromFirebase(category: category.toString(), id: id.toString(), map: val.cast<String, dynamic>()));
          }
        });
      }
    });

    _allRecipes = parsed;
    notifyListeners();
  }

  List<Recipe> get filteredRecipes {
    Iterable<Recipe> list = _allRecipes;
    if (_selectedCategory != 'All') {
      list = list.where((r) => r.category == _selectedCategory);
    }
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      list = list.where((r) => r.name.toLowerCase().contains(q));
    }
    return list.toList();
  }

  // Favourites
  final Set<String> _favouriteIds = <String>{};
  Set<String> get favouriteIds => _favouriteIds;

  StreamSubscription<DatabaseEvent>? _favSub;

  void listenToFavourites() {
    _favSub?.cancel();
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      _favouriteIds.clear();
      notifyListeners();
      return;
    }
    final ref = _db.child('users/$uid/favourites');
    _favSub = ref.onValue.listen((event) {
      _favouriteIds.clear();
      final val = event.snapshot.value;
      if (val is Map) {
        for (final key in val.keys) {
          _favouriteIds.add(key.toString());
        }
      }
      notifyListeners();
    });
  }

  Future<void> toggleFavourite(Recipe recipe) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    final ref = _db.child('users/$uid/favourites/${recipe.id}');
    if (_favouriteIds.contains(recipe.id)) {
      await ref.remove();
      _favouriteIds.remove(recipe.id);
    } else {
      await ref.set(true);
      _favouriteIds.add(recipe.id);
    }
    notifyListeners();
  }

  List<Recipe> get favouriteRecipes =>
      _allRecipes.where((r) => _favouriteIds.contains(r.id)).toList();
}


