import 'package:flutter/material.dart';
import 'package:untitled2/Entity/student.dart';
import 'package:untitled2/screens/displayStudent.dart';
import 'package:untitled2/service/studentService.dart';
class EditStudent extends StatelessWidget {
  StudentService? service;
  int index=-1;
  Student? student;

  TextEditingController t1=new TextEditingController();
  TextEditingController t2=new TextEditingController();
  TextEditingController t3=new TextEditingController();
  
  EditStudent(StudentService service,int index)
  {
    this.service=service;
    this.index=index;
    
    student=this.service!.getStudentByIndex(this.index);
    t1.text=student!.getName();
    t2.text=student!.getRoll().toString();
    t3.text=student!.getMarks().toString();
  }

  void changes()
  {
    student!.setName(t1.text);
    student!.setRoll(int.parse(t2.text));
    student!.setMarks(int.parse(t3.text));
    service!.setStudent(student!, index);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text("Edit Screen",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w600),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: t1,decoration: InputDecoration(labelText:"Name:", enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.blue,width: 2)),focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.red))),
            ),SizedBox(height: 12,),
            TextField(
              controller: t2,decoration: InputDecoration(labelText: "Roll Number:", enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.blue,width: 2)),focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.red))),
            ),SizedBox(height: 12,),
            TextField(
              controller: t3, decoration: InputDecoration(labelText: "Marks Number:", enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.blue,width: 2)),focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.red))),
            ),SizedBox(height: 12,),
            ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.blue,minimumSize: Size(80, 50),),
                onPressed: ()=>{
              changes(),
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>DisplayStudent(service!)))
            }, child: Text("Edit",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w500),))
          ],
        ),
      ),
    );
  }
}
