import 'package:flutter/material.dart';
import 'package:untitled2/Entity/student.dart';
import 'package:untitled2/screens/editScreen.dart';
import 'package:untitled2/service/studentService.dart';
class DisplayStudent extends StatefulWidget {
  StudentService? service;
  List<Student>data=[];
  DisplayStudent(StudentService service)
  {
    this.service=service;
    data=this.service!.showAllStudent();
  }

  @override
  State<DisplayStudent> createState() => _DisplayStudentState();
}

class _DisplayStudentState extends State<DisplayStudent> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.blue,foregroundColor: Colors.white,
        title: Text("Display Student",style: TextStyle(color: Colors.white,fontSize: 25,fontWeight: FontWeight.w600),),
      ),
      body: ListView.builder(
        itemCount: widget.data.length,
          itemBuilder: (context,index)=>Card(
            child: ListTile(
              leading: IconButton(onPressed: ()=>{
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>EditStudent(widget.service!,index)))
              }, icon: Icon(Icons.edit,color: Colors.blue,)),
              title: Text("${widget.data[index].name}",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
              subtitle: Text("Roll Number ${widget.data[index].getRoll()} \t Marks ${widget.data[index].getMarks()}",style: TextStyle(fontSize: 14,color: Colors.grey),),
              trailing: IconButton(onPressed: ()=>{
                widget.service!.removeStudentByIndex(index),
                setState(() {
            
                })
              }, icon:Icon(Icons.delete,color: Colors.red,)),
            ),
          ),
      ),
    );
  }
}
