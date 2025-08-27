import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Home Page ',
      theme: ThemeData(primaryColor: const Color.fromARGB(255, 221, 135, 164)),
      home: Homepage(),
    );
  }
}


class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CupertinoNavigationBar.large(
        largeTitle: Text('Home Page ', style: TextStyle(color: Colors.black)),
      ),

      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.accessibility_outlined)),
            title: Text(
              'alek',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
            ),
            subtitle: Text('senior'),
          ),
          Card(
            color: const Color.fromARGB(255, 113, 90, 177),
            child: Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Row(
                children: [
                  CircleAvatar(child: Icon(Icons.access_alarm_outlined)),
                  SizedBox(
                    width: MediaQuery.sizeOf(context).width - 76,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Text('sarah'),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Text('brbr'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
