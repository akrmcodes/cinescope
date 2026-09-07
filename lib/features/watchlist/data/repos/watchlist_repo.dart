import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cinescope/features/movies/data/models/movie.dart';

/// Firestore CRUD for the user's watchlist.
class WatchlistService {
  WatchlistService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _watchlistRef(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('watchlist');
  }

  /// Saves a movie to the user's watchlist.
  Future<void> addMovie(String userId, Movie movie) async {
    final data = movie.toJson();
    data['addedAt'] = FieldValue.serverTimestamp();
    await _watchlistRef(userId).doc(movie.id.toString()).set(data);
  }

  /// Removes a movie from the user's watchlist.
  Future<void> removeMovie(String userId, int movieId) async {
    await _watchlistRef(userId).doc(movieId.toString()).delete();
  }

  /// Live stream of all watchlist movies for a user.
  Stream<List<Movie>> getWatchlist(String userId) {
    return _watchlistRef(userId).snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => Movie.fromJson(doc.data()))
          .toList();
    });
  }
}
