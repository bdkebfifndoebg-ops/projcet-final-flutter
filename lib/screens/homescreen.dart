import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'AddEditNoteScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final notesRef = FirebaseDatabase.instance.ref("notes");
  Map<String, dynamic> notesMap = {};

  @override
  void initState() {
    super.initState();
    fetchNotes();
  }

  void fetchNotes() {
    // الاستماع لأي تغييرات في Firebase
    notesRef.onValue.listen((event) {
      final data = event.snapshot.value;
      if (data != null && data is Map) {
        setState(() {
          notesMap = Map<String, dynamic>.from(data);
        });
      } else {
        setState(() {
          notesMap = {};
        });
      }
    });
  }

  void deleteNote(String id) async {
    await notesRef.child(id).remove();
  }

  @override
  Widget build(BuildContext context) {
    final notesList = notesMap.entries
        .map((e) => {"firebaseId": e.key, ...Map<String, dynamic>.from(e.value)})
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("My Notes"),
        backgroundColor: Colors.pinkAccent[100],
      ),
      body: notesList.isEmpty
          ? Center(child: Text("No notes yet"))
          : ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: notesList.length,
        itemBuilder: (context, index) {
          final note = notesList[index];
          return Card(
            child: ListTile(
              title: Text(note['title']),
              subtitle: Text(note['description']),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.edit),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddEditNoteScreen(existingItem: note),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      deleteNote(note['firebaseId']);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pinkAccent[100],
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddEditNoteScreen()),
          );
        },
      ),
    );
  }
}





































