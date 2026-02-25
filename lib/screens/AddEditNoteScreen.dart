import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class AddEditNoteScreen extends StatefulWidget {
  final Map<String, dynamic>? existingItem;

  const AddEditNoteScreen({super.key, this.existingItem});

  @override
  State<AddEditNoteScreen> createState() => _AddEditNoteScreenState();
}

class _AddEditNoteScreenState extends State<AddEditNoteScreen> {
  final notesRef = FirebaseDatabase.instance.ref("notes");
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    titleController =
        TextEditingController(text: widget.existingItem?['title'] ?? '');
    descriptionController =
        TextEditingController(text: widget.existingItem?['description'] ?? '');
  }

  void saveNote() async {
    final title = titleController.text.trim();
    final description = descriptionController.text.trim();

    if (title.isEmpty || description.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Please fill all fields")));
      return;
    }

    setState(() => isSaving = true);

    if (widget.existingItem != null) {
      // تحديث Firebase
      await notesRef
          .child(widget.existingItem!['firebaseId'])
          .update({"title": title, "description": description});
    } else {
      // إضافة Firebase
      final firebaseRef = notesRef.push();
      await firebaseRef.set({"title": title, "description": description});
    }

    if (!mounted) return;
    Navigator.pop(context); // العودة للهوم بعد الحفظ
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingItem != null ? "Edit Note" : "Add Note"),
        backgroundColor: Colors.pinkAccent[100],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: "Title"),
            ),
            SizedBox(height: 15),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(labelText: "Description"),
            ),
            SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isSaving ? null : saveNote,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black87.withOpacity(0.7),
                  foregroundColor: Colors.white,
                ),
                child: Text(isSaving ? "Saving..." : "Save"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

