import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Ajouter un commentaire et une note pour un artiste
  Future<void> addReview(String artistId, String userId, String comment, double rating) async {
    await _firestore.collection('reviews').add({
      'artistId': artistId,
      'userId': userId,
      'comment': comment,
      'rating': rating,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  // Récupérer les commentaires d'un artiste
  Stream<QuerySnapshot> getArtistReviews(String artistId) {
    return _firestore
        .collection('reviews')
        .where('artistId', isEqualTo: artistId)
        .orderBy('timestamp', descending: true)
        .snapshots();
  }
}
