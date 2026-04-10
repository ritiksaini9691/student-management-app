import 'package:flutter/material.dart';
import 'package:untitled2/screens/SearchStudent.dart';
import 'package:untitled2/screens/TopperStudent.dart';
import 'package:untitled2/screens/addStudent.dart';
import 'package:untitled2/screens/displayStudent.dart';
import 'package:untitled2/screens/failStudent.dart';
import 'package:untitled2/service/studentService.dart';

void main() {
  runApp(Home());
}

class Home extends StatelessWidget {
  StudentService service = StudentService();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(service),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final StudentService service;

  HomeScreen(this.service);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Student Management", style: TextStyle(fontWeight: FontWeight.bold),),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            menuCard(context, "Add Student", Icons.person_add, Colors.green,
                AddStudent(service)),

            menuCard(context, "Display", Icons.list_alt, Colors.blue,
                DisplayStudent(service)),

            menuCard(context, "Search", Icons.search, Colors.orange,
                SearchStudent(service)),

            menuCard(context, "Topper", Icons.emoji_events, Colors.purple,
                TopperStudent(service)),

            menuCard(context, "Fail Students", Icons.warning, Colors.red,
                FailStudent(service)),
          ],
        ),
      ),
    );
  }
  Widget menuCard(BuildContext context, String title, IconData icon,
      Color color, Widget page) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
      child: Card(
        elevation: 10,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: LinearGradient(
              colors: [color.withOpacity(0.8), color],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.white),
              SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}