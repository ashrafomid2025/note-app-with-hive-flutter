import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:note_app_with_hive/l10n/app_localization.dart';
import 'package:note_app_with_hive/models/note.dart';
import 'package:note_app_with_hive/pages/create_note_page.dart';
import 'package:note_app_with_hive/provider/theme_provider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  final Function(String Locale) changeLang;
  HomePage({required this.changeLang});
  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final box = Hive.box<Note>('notes');

  // late List<Note> allNotes;

  int itemsPerRow = 2;

  @override
  Widget build(BuildContext context) {
    dynamic l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.homepageAppBar)),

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
            SizedBox(height: 10),
            ListTile(
              title: Text(l10n.drawerManage),
              leading: Icon(Icons.manage_accounts_outlined),
              onTap: () {},
            ),
            SizedBox(height: 10),

            PopupMenuButton(
              onSelected: (value) {
                context.read<ThemeProvider>().ToggleTheme(value);
              },
              itemBuilder: (context) => [
                PopupMenuItem(value: "dark", child: Text("Dark")),

                PopupMenuItem(value: "light", child: Text("Light")),
              ],
              child: ListTile(
                leading: Icon(Icons.dark_mode_outlined),
                title: Text(l10n.drawerTheme),
              ),
            ),

            ListTile(
              title: Text(l10n.drawerLang),
              leading: Icon(Icons.language),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  builder: (context) {
                    return Container(
                      height: 300,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListTile(
                              title: Text('فارسی'),
                              leading: Text("Fa"),
                              onTap: () {
                                widget.changeLang("fa");
                                Navigator.pop(context);
                              },
                            ),
                            SizedBox(height: 10),
                            ListTile(
                              title: Text("English"),
                              leading: Text("En"),
                              onTap: () {
                                widget.changeLang("en");
                                Navigator.pop(context);
                              },
                            ),
                            SizedBox(height: 10),
                            ListTile(
                              title: Text("پشتو"),
                              leading: Text("Ps"),
                              onTap: () {
                                widget.changeLang("ps");
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(l10n.homepageTitle, style: TextStyle(fontSize: 28)),
                PopupMenuButton(
                  icon: Icon(Icons.more_vert),
                  onSelected: (value) {
                    setState(() {
                      itemsPerRow = value;
                    });
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(value: 2, child: Text("Grid")),
                    PopupMenuItem(value: 1, child: Text("List")),
                  ],
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(l10n.homepageDescription),
            SizedBox(height: 8),
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: box.listenable(),
                builder: (cotext, Box<Note> noteBox, _) {
                  final allNotes = noteBox.values.toList();
                  if (allNotes.isEmpty) {
                    return Center(child: Text("No note exist"));
                  }

                  return GridView.builder(
                    itemCount: allNotes.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      mainAxisExtent: 130,
                      crossAxisCount: itemsPerRow,
                      crossAxisSpacing: 3,
                    ),
                    itemBuilder: ((context, index) {
                      final currentNote = allNotes[index];
                      return Card(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    currentNote.title,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  PopupMenuButton(
                                    icon: Icon(Icons.more_vert),
                                    onSelected: (value) {
                                      if (value == "delete") {
                                        showDialog(
                                          context: context,
                                          builder: ((context) {
                                            return AlertDialog(
                                              title: Text("Delete a note"),
                                              content: SingleChildScrollView(
                                                child: Text(
                                                  "Are you sure you want to delete this note?",
                                                ),
                                              ),
                                              actions: [
                                                ElevatedButton(
                                                  onPressed: () => {
                                                    Navigator.pop(context),
                                                  },
                                                  child: Text("Cancel"),
                                                ),

                                                ElevatedButton(
                                                  onPressed: () => {
                                                    currentNote.delete(),
                                                    Navigator.pop(context),
                                                  },
                                                  child: Text("Delete"),
                                                ),
                                              ],
                                            );
                                          }),
                                        );
                                      } else {}
                                    },
                                    itemBuilder: (context) => [
                                      PopupMenuItem(
                                        value: "delete",
                                        child: Text("Delete"),
                                      ),
                                      PopupMenuItem(
                                        value: "update",
                                        child: Text("Update"),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              Text(
                                currentNote.Content,
                                style: TextStyle(
                                  fontSize: 15,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  );
                },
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
