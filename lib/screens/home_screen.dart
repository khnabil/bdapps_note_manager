import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/note_model.dart';
import '../services/firestore_service.dart';
import 'editor_screen.dart';

class HomeScreen extends StatelessWidget {
  final String userKey;
  final FirestoreService _firestoreService = FirestoreService();

  HomeScreen({Key? key, required this.userKey}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('My Notes', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 28)),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => EditorScreen(userKey: userKey)),
              );
            },
            child: const Text('New', style: TextStyle(color: Colors.blue, fontSize: 16)),
          )
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestoreService.getNotes(userKey),
        builder: (context, snapshot) {
          if (snapshot.hasError) return const Center(child: Text('Error loading notes'));
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          
          final notes = snapshot.data!.docs.map((doc) => Note.fromFirestore(doc)).toList();

          if (notes.isEmpty) {
            return const Center(child: Text('No notes yet. Create one!', style: TextStyle(color: Colors.grey)));
          }

          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  title: Text(note.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF1E293B))),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8.0), // Fixed syntax here
                    child: Text(note.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.grey),
                    onPressed: () => _firestoreService.deleteNote(note.id),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditorScreen(userKey: userKey, existingNote: note),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}