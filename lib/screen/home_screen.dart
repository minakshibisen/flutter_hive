import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hive DataBase')),
      body: Column(
        children: [
          FutureBuilder(
            builder: (context, snapshot) {
              return Column(
                children: [
                  Text(snapshot.data!.get('name').toString()),
                  Text(snapshot.data!.get('details').toString()),
                  Text(snapshot.data!.get('fluffy').toString()),
                  Text(snapshot.data!.get('name').toString())
                ],
              );
            },
            future: Hive.openBox('miankshi'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          var box = await Hive.openBox('minakshi');
          box.put('name', 'minakshi');
          box.put('details', {'pro': 'developer', 'name': 'minakshi'});
          print(box.get('name'));
          print(box.get('details')['pro']);
          var catbox = await Hive.openBox<Map>('Cat');
          catbox.put('fluffy', {'name':'fluffy','age':'4'});
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
