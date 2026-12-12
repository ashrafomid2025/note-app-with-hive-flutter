import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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

      drawer: Drawer(
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            DrawerHeader(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    l10n.drawerHeader,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            ListTile(
              title: Text(l10n.drawerHome),
              leading: Icon(Icons.home),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            SizedBox(height: 8),
            ListTile(
              title: Text(l10n.drawerCreate),
              leading: Icon(Icons.note_add),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CreateNotePage()),
                );
              },
            ),
            SizedBox(height: 8),
            ListTile(
              title: Text(l10n.drawerManage),
              leading: Icon(Icons.manage_accounts_outlined),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            SizedBox(height: 8),
            ListTile(
              title: Text(l10n.drawerTheme),
              leading: Icon(Icons.sunny),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            SizedBox(height: 8),

            ListTile(
              title: Text(l10n.drawerLang),
              leading: Icon(Icons.language),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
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
                  mainAxisExtent: 120,
                  crossAxisCount: 2,
                  crossAxisSpacing: 5,
                ),
                itemBuilder: ((context, index) {
                  final currentNote = allNotes[index];
                  return Container(
                    width: double.infinity,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(blurRadius: 12, color: Colors.grey.shade50),
                      ],
                      border: Border.all(
                        color: currentNote.completed
                            ? Colors.green.shade500
                            : Colors.red.shade500,
                        width: 2,
                      ),
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentNote.title,
                            style: GoogleFonts.inter(
                              fontSize: 22,
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            currentNote.Content,
                            style: TextStyle(overflow: TextOverflow.ellipsis),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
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
