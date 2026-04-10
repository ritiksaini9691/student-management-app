import 'package:flutter/material.dart';
import 'package:untitled2/Entity/student.dart';
import 'package:untitled2/service/studentService.dart';
class TopperStudent extends StatefulWidget {
  StudentService? service;
  Student? student;
  TopperStudent(StudentService service)
  {
    this.service=service;
    student=this.service!.topperStudent();
  }

  @override
  State<TopperStudent> createState() => _TopperStudentState();
}

class _TopperStudentState extends State<TopperStudent> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text("Student Topper List",style: TextStyle(color: Colors.white,fontSize: 25,fontWeight: FontWeight.w600),),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child:widget.student==null?
            Center(
              child: Text("No Topper Found",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
            ):
        Card(
          child: ListTile(
            title: Text("Name: ${widget.student!.getName()}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
            subtitle: Text("Roll: ${widget.student!.getRoll()}\t Marks: ${widget.student!.getMarks()}",style: TextStyle(fontSize: 18,color: Colors.grey),),
          ),
        ),
      )
    );
  }
}
