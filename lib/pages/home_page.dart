import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:note_app_with_hive/l10n/app_localization.dart';
import 'package:note_app_with_hive/models/note.dart';
import 'package:note_app_with_hive/pages/create_note_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final box = Hive.box<Note>('notes');

  late List<Note> allNotes;
  @override
  void initState() {
    super.initState();
    setState(() {
      allNotes = box.values.toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    dynamic l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homepageAppBar),
        foregroundColor: Colors.white,
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.homepageTitle),
          SizedBox(height: 8),
          Text(l10n.homepageDescription),
          SizedBox(height: 8),
          Expanded(
            child: GridView.builder(
              itemCount: allNotes.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 5,
                mainAxisSpacing: 5,
              ),
              itemBuilder: ((context, index) {
                final currentNote = allNotes[index];
                return Card(child: Column(children: [Text(currentNote.title)]));
              }),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CreateNotePage()),
          );
        },
        child: Icon(Icons.note_add),
      ),
    );
  }
}
