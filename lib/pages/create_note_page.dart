import 'package:flutter/material.dart';
import 'package:note_app_with_hive/l10n/app_localization.dart';

class CreateNotePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _CreateNotePageState();
}

class _CreateNotePageState extends State<CreateNotePage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController title = TextEditingController();
  TextEditingController content = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n!.createNoteAppbar)),
      body: Column(
        children: [
          Form(
            child: Column(
              key: _formKey,
              children: [
                TextFormField(
                  controller: title,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: l10n.createNoteTitle,
                  ),
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: content,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: l10n.createNoteContent,
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {},
                  child: Text(l10n.createNoteButton),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
