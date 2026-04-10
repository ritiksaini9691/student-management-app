import 'package:flutter/material.dart';
import 'package:untitled2/Entity/student.dart';
import 'package:untitled2/screens/displayStudent.dart';
import 'package:untitled2/service/studentService.dart';
class AddStudent extends StatelessWidget {
  StudentService? service;
  AddStudent(StudentService service)
  {
    this.service=service;
  }
  TextEditingController t1=new TextEditingController();
  TextEditingController t2=new TextEditingController();
  TextEditingController t3=new TextEditingController();

  void addStudent()
  {
    Student student=new Student();
    student.setName(t1.text);
    student.setRoll(int.parse(t2.text));
    student.setMarks(int.parse(t3.text));
    service!.addStudent(student);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue,
        title: Text("Add Student",style: TextStyle(color: Colors.white,fontSize: 25,fontWeight: FontWeight.w600),),
      ),body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
        children: [
          TextField(
            controller: t1,decoration: InputDecoration(labelText: "Enter Student Name", hintStyle: TextStyle(fontSize: 15,color: Colors.grey,), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.blue,width: 2)), focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.red))),
          ),SizedBox(height: 10,),
          TextField(
            controller: t2,decoration: InputDecoration(labelText: "Enter Roll Number", hintStyle: TextStyle(fontSize: 15,color: Colors.grey,), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.blue,width: 2)), focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.red))),
          ),SizedBox(height: 10,),
          TextField(
            controller: t3,decoration: InputDecoration(labelText: "Enter Marks", hintStyle: TextStyle(fontSize: 15,color: Colors.grey,), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.blue,width: 2)), focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.red))),
          ),
          SizedBox(height: 10,),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.blue,minimumSize: Size(150, 50),),
              onPressed: ()=>{
            Navigator.pop(context),
            addStudent()
          } ,child:Text("Add Student",style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w500),)),
          SizedBox(height: 20,),],
        ),
      ),
    );
  }
}
