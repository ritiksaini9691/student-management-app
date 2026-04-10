import 'package:flutter/material.dart';
import 'package:untitled2/Entity/student.dart';
import 'package:untitled2/service/studentService.dart';

class FailStudent extends StatelessWidget {
  StudentService? service;
  List<Student> data=[];        //empty list
  FailStudent(StudentService service)
  {
    this.service=service;
    data=this.service!.getFailStudent();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text("Fail Students",style: TextStyle(color: Colors.white,fontSize: 25,fontWeight: FontWeight.w600),),
      ),
      body:data.isEmpty?
          Center(
            child: Text("No Fail Student",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
          ):
      ListView.builder(
        itemCount: data.length,
        itemBuilder: (context,index)=>Card(
          child: ListTile(
            title: Text("${data[index].getName()}",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
            subtitle: Text("Roll ${data[index].getRoll()}\t Marks ${data[index].getMarks()}",style: TextStyle(fontSize: 14,color: Colors.grey),),
          ),
        ),
      )
    );
  }
}
