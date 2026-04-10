import 'package:untitled2/Entity/student.dart';
class StudentService
{
  List<Student>data=[];
  StudentService()
  {
    Student student1=new Student();
    student1.setName("Suraj");
    student1.setRoll(34);
    student1.setMarks(200);

    Student student2=new Student();
    student2.setName("Vinod");
    student2.setRoll(23);
    student2.setMarks(250);


    Student student3=new Student();
    student3.setName("Mohan");
    student3.setRoll(21);
    student3.setMarks(100);

    Student student4=new Student();
    student4.setName("Anil");
    student4.setRoll(50);
    student4.setMarks(800);

    data.add(student1);
    data.add(student2);
    data.add(student3);
    data.add(student4);

  }
  void addStudent(Student student)
  {
    data.add(student);
  }
  List<Student>showAllStudent()
  {
    return data;
  }
  void removeStudentByIndex(int index)
  {
    data.removeAt(index);
  }
  Student getStudentByIndex(int index)
  {
    return data[index];
  }
  void setStudent(Student student,int index)
  {
    data[index]=student;
  }
  /*
  * probability
  * 1. list can be empty
  * 2. list contain single object
  * 3. list contain multiple object
  * */
  List<Student> searchStudent2(String name)
  {
    List<Student> found=[];
    data.forEach((item)=>{
      if(item.getName().toLowerCase()==name.toLowerCase())
        {
          found.add(item)
        }
    });
    return found;
  }
  Student? topperStudent()
  {
    Student? student;
    int highestMarks=300;
    data.forEach((item)=>{
      if(item.getMarks()>highestMarks)
        {
          highestMarks=item.getMarks(),
          student=item
        }
    });
    if(student == null)
    {
      print("No Topper Found");
      return null;
  }
    return student;
  }
  List<Student> getFailStudent()
  {
    List<Student> found=[];
    data.forEach((item)=>{
      if(item.getMarks()<300)
        {
          found.add(item),
        }
    });
    return found;
  }
}