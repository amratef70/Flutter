import 'package:flutter/material.dart';
import 'networks.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("  فحص الشبكات اللاسلكية", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25,color: Colors.white)),
        backgroundColor: Colors.deepPurpleAccent,
        centerTitle: true,
      ),

      drawer: Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.deepPurpleAccent,
            ),
            child: Text(
              'Settings',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),

            ),
          ),
          ListTile(
            leading: Icon(Icons.brightness_6),
            title: const Text('theam',style: TextStyle(fontSize: 17,),),
            trailing: Switch(
              value: true,
              onChanged: (bool value) {

              },
            ),
          ),
        ],
      ),
    ),


    );
  }
}
