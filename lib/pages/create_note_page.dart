import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:note_app_with_hive/l10n/app_localization.dart';
import 'package:note_app_with_hive/models/note.dart';

class CreateNotePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _CreateNotePageState();
}

class _CreateNotePageState extends State<CreateNotePage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController title = TextEditingController();
  TextEditingController content = TextEditingController();
  void handleSave() {
    if (_formKey.currentState!.validate()) {
      final box = Hive.box<Note>("notes");
      box.add(Note(title: title.text, Content: content.text, completed: false));
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("a note added succesffully")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n!.createNoteAppbar),
        actions: [
          MaterialButton(onPressed: handleSave, child: Icon(Icons.check)),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 20),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: title,
                    validator: (value) {
                      if (value!.length == 0 && value.isEmpty) {
                        return "title is required";
                      }
                      if (value.length < 4) {
                        return "title must be at least 4 chars";
                      }
                    },
                    decoration: InputDecoration(
                      enabledBorder: UnderlineInputBorder(),
                      hintText: l10n.createNoteTitle,
                    ),
                  ),
                  SizedBox(height: 15),

                  TextFormField(
                    maxLines: 9,
                    minLines: 4,

                    validator: (value) {
                      if (value!.length == 0 && value.isEmpty) {
                        return "Content is required";
                      }
                      if (value.length < 8) {
                        return "Content must be at least 8 chars";
                      }
                    },
                    controller: content,
                    decoration: InputDecoration(
                      hintText: l10n.createNoteContent,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
