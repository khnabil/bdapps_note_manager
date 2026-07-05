import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference _notesCollection = FirebaseFirestore.instance.collection('notes');

  // CREATE
  Future<void> addNote(String title, String description, String userKey) async {
    await _notesCollection.add({
      'title': title,
      'description': description,
      'userKey': userKey,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // READ (Stream for real-time updates)
  Stream<QuerySnapshot> getNotes(String userKey) {
    return _notesCollection
        .where('userKey', isEqualTo: userKey)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // UPDATE
  Future<void> updateNote(String docId, String title, String description) async {
    await _notesCollection.doc(docId).update({
      'title': title,
      'description': description,
    });
  }

  // DELETE
  Future<void> deleteNote(String docId) async {
    await _notesCollection.doc(docId).delete();
  }
}