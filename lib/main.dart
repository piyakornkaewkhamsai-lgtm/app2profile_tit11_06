import 'package:app2profile_tit11_06/Screen/Profile.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: "App2",
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(
            title: const Text("piyakorn kaewkhamsai"),
            actions: [
              IconButton(onPressed: (){

              }, icon: Icon(Icons.menu))
            ],
          ),
          body: const Profile(),
        )
    );
  }
}
