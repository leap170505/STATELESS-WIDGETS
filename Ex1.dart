import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: HomeApp()));
}

class HomeApp extends StatelessWidget {
  const HomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My Hobbies'),
          backgroundColor: Colors.tealAccent,
        ),
        body: Container(
          padding: const EdgeInsets.all(40),
          color: Colors.grey[300],
          child: Column(
            children: [
              HobbyCard(
                icon: Icon(Icons.travel_explore, color: Colors.white),
                title: 'Travelling',
                bgColor: Colors.green,
              ),
              HobbyCard(
                icon: Icon(
                  Icons.skateboarding,
                  color: const Color.fromARGB(255, 255, 255, 255),
                ),
                title: 'Skating',
                bgColor: const Color.fromARGB(255, 137, 144, 138),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HobbyCard extends StatelessWidget {
  final Icon icon;
  final String title;
  final Color bgColor;
  const HobbyCard({
    super.key,
    required this.icon,
    required this.title,
    this.bgColor = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.symmetric(
        horizontal: 40,
        vertical: 15,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Row(
          children: [
            Padding(padding: EdgeInsets.fromLTRB(30, 10, 20, 10), child: icon),
            Text(
              title,
              style: TextStyle(
                decoration: TextDecoration.none,
                fontFamily: 'robotoMono',
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
