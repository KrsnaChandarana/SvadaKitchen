import 'package:firebase_database/firebase_database.dart';

class FirebaseService {
  final DatabaseReference _ref = FirebaseDatabase.instance.ref();

  DatabaseReference recipesRef() => _ref.child('recipes');
  DatabaseReference userFavouritesRef(String uid) => _ref.child('users/$uid/favourites');
}


