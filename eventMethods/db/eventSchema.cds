namespace demo.student.db;

entity Students{
    key ID:Integer;
    name:String;
    age:Integer;
    courseDetails:Composition of many studentCourse on courseDetails.studentID.ID=$self.ID;

}
entity Course  {
    Key ID:Integer;
    courseName:String;
    studentDetails:Composition of many studentCourse on studentDetails.courseID.ID=$self.ID;

}
entity  studentCourse {
    key studentID:Association to Students;
    key courseID:Association to Course;
}