import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:note_app_with_hive/l10n/app_localization.dart';

class HomePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    dynamic l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homepage),
        foregroundColor: Colors.white,
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              MaterialButton(
                onPressed: () {
                  final box = Hive.box("test");
                  box.put("name", "Layla Ahmadi");
                  box.put("age", 23);
                },
                color: Colors.blueAccent,
                child: Text(l10n.homepage),
              ),
              MaterialButton(
                onPressed: () {
                  final box = Hive.box("test");
                  String username = box.get("name");
                  print(username);
                },
                color: Colors.blueAccent,
                child: Text("Read"),
              ),
              //
              MaterialButton(
                onPressed: () {
                  final box = Hive.box("test");
                  box.delete("name");
                },
                color: Colors.blueAccent,
                child: Text("Delete"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
