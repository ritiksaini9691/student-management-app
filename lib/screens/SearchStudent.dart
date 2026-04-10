import 'package:flutter/material.dart';
import 'package:untitled2/Entity/student.dart';
import 'package:untitled2/service/studentService.dart';

class SearchStudent extends StatefulWidget {
  StudentService? service;


  SearchStudent(StudentService service) {
    this.service = service;
  }

  @override
  State<SearchStudent> createState() => _SearchStudentState();
}

class _SearchStudentState extends State<SearchStudent> {
  List<Student> found=[];

  TextEditingController t1 = new TextEditingController();
  void searchStudent(String name)
  {
    found=this.widget.service!.searchStudent2(name);
    setState(() {

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
          title: Text("Student Search",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w600),)),
      body: Container(
        color: Colors.grey[200],
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  color: Colors.grey[200],
                  child: Column(
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width,
                        child: Row(
                          children: [
                            Text("Search Student",style: TextStyle(fontWeight: FontWeight.w500,fontSize: 18),),
                            SizedBox(width: 20,),
                            SizedBox(
                              width: 200,
                              child: TextField(
                                controller: t1,
                                decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(12),),hintText: "Search here", focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12),borderSide: BorderSide(color: Colors.red))),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 15,),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue,minimumSize: Size(100, 45),),
                        onPressed: () {
                          searchStudent(t1.text);
                        },
                        child: Text("Find Student",style: TextStyle(color: Colors.white,fontSize: 15,fontWeight: FontWeight.w500),),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
                flex: 4,
                child: Container(
                    color: Colors.grey[200],
                  child: found.isEmpty?
                  Text("Student not found",style: TextStyle(fontSize: 16,))
                  :ListView.builder(
                    itemCount: found.length,
                    itemBuilder: (context,index)=>ListTile(
                    title: Text("Name: ${found[index].getName()}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                      subtitle:Text("Roll Number: ${found[index].getRoll().toString()}\t Marks: ${found[index].getMarks().toString()}",style: TextStyle(fontSize: 16,color: Colors.grey),),
                    )
                  ),
                ),
            ),
          ],
        ),
      ),
    );
  }
}
