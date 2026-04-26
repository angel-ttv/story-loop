import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final User? _user = FirebaseAuth.instance.currentUser;

  // --- 1. PUBLICAR UNA OBRA PRO ---
  Future<void> publishWork({
    required String title,
    required String content,
    required String type,
    String? coverUrl,
  }) async {
    // Promoción local de la variable para que Dart sepa que no es nula
    final currentUser = _user;
    if (currentUser == null) return;

    await _db.collection('posts').add({
      'title': title,
      'contentHTML': content,
      'format': type,
      'authorName': currentUser.displayName ?? "Autor Anónimo",
      'authorId': currentUser.uid,
      'authorPhoto': currentUser.photoURL ?? "",
      'coverUrl': coverUrl ?? "",
      'timestamp': FieldValue.serverTimestamp(),
      'status': 'published',
      'likes': 0,
      'ecos': 0,
      'isZenith': false,
      'isEco': false,
    });
  }

  // --- 2. OBTENER EL FEED (HORIZONTE PRO) ---
  Stream<QuerySnapshot> getHorizonte() {
    return _db
        .collection('posts')
        .where('status', isEqualTo: 'published')
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  // --- 3. SISTEMA DE LIKES (ATÓMICO) ---
  Future<void> toggleLike(String postId) async {
    final currentUser = _user;
    if (currentUser == null) return;

    final postRef = _db.collection('posts').doc(postId);
    final likeRef = postRef.collection('likes').doc(currentUser.uid);

    final likeDoc = await likeRef.get();

    if (likeDoc.exists) {
      await likeRef.delete();
      await postRef.update({'likes': FieldValue.increment(-1)});
    } else {
      await likeRef.set({'timestamp': FieldValue.serverTimestamp()});
      await postRef.update({'likes': FieldValue.increment(1)});
    }
  }

  // --- 4. SISTEMA DE REPOSTEO (ECOS) ---
  Future<void> repostWork(String originalPostId) async {
    final currentUser = _user;
    if (currentUser == null) return;

    DocumentSnapshot original = await _db
        .collection('posts')
        .doc(originalPostId)
        .get();
    if (!original.exists) return;

    Map<String, dynamic> data = original.data() as Map<String, dynamic>;

    await _db.collection('posts').add({
      'isEco': true,
      'originalPostId': originalPostId,
      'originalAuthor': data['authorName'],
      'authorName': currentUser.displayName,
      'authorId': currentUser.uid,
      'title': data['title'],
      'contentHTML': data['contentHTML'],
      'coverUrl': data['coverUrl'],
      'format': data['format'],
      'timestamp': FieldValue.serverTimestamp(),
      'status': 'published',
      'likes': 0,
      'ecos': 0,
    });

    await _db.collection('posts').doc(originalPostId).update({
      'ecos': FieldValue.increment(1),
    });
  }

  // --- 5. OBTENER OBRAS DE UN USUARIO ESPECÍFICO ---
  Stream<QuerySnapshot> getUserWorks(String userId) {
    return _db
        .collection('posts')
        .where('authorId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots();
  }
}
