using {student.db as db} from '../db/student';
@path:'api'
service studentApi{
    //entity student as projection on db.Student;
       
    
    //entity  course as projection on db.Course;

    //entity studentCourse as projection on db.studentCourse;

    //entity customer as projection on db.customer1;
    
    entity order as projection on db.order1;

    entity customerdetail as projection on db.customerdetails;

    entity  orderdetail as projection on db.orderdetails;

    entity Customer as projection on db.CustomerHome;
    
    entity Address as projection on db.Address;

    entity studentD as projection on db.studentD;

    entity courseD as projection on db.courseD;

    entity  studentcourse as projection on db.studentcourse;
         
//action assignCourse(ID: Integer, name:String) returns student;
}
