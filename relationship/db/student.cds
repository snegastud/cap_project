namespace student.db;


// one student can have entrolled many course
/*entity student{
    key ID:Integer;
    name:String;
    
    course:Association to many course on course.student=$self;
}

entity course{      
    key ID:Integer;
    courseName:String;
    student:Association to student;
}*/

// one to one one student have one course.
/*entity student{
    key ID:Integer;
    name:String;
 
    course:Association to one course ;
}

entity course{
    key ID:Integer;
    courseName:String;
    

}*/
/*entity student{
    key ID:Integer;
    name:String;
 
    course:Composition of one course on course.student=$self;
}

entity course{
    key ID:Integer;
    courseName:String;
    student:Association to student;
    

}*/

/*entity Student{
    key ID:Integer;
    name:String;
    age:Integer;

    coursedetails:Association to many studentCourse on coursedetails.student.ID=ID;
     
}


entity Course{
    key ID:Integer;
    courseName:String;
    
    studentdetails:Association to  many studentCourse on studentdetails.courseName.ID=ID;
}

entity studentCourse{
    key student:Association to Student;
    key courseName:Association to Course;
}*/

//one to many many to one with self
/*entity customer {
    Key ID:Integer;
    name:String;
    orders:Association to  many order on orders.customer=$self;
 // orders is pointing to customer so reference its come from other side =its refer the current entitiy
}
entity order{
    key ID:Integer;
    orderDetails:String;
    customer:Association to customer;  

}*/
entity customer1 {
    Key ID:Integer;
    name:String;
     // orders is association field name  i mention here ass to many which means one customer can have many orders .
     //so it link established between order1 with customer1 using customere_id foregin key =left side its refere the current primary key
    orders:Association to  many order1 on orders.customer_ID=ID;
 // orders is pointing to customer so reference its come from other side =its refer the current entitiy
}
entity order1{
    key ID:Integer;
    orderDetails:String;
    customer_ID:Integer;
  

}
// one to many many to one compostion
entity customerdetails{
    key ID: Integer;
    name: String;

    orders: Composition of many orderdetails
        on orders.customer = $self;
}

entity orderdetails {
    key ID: Integer;
    orderDetails: String;

    customer: Association to customerdetails; 
}
//withoutself

entity customerdetail{
    key ID: Integer;
    name: String;

    orders: Composition of many orderdetail
        on orders.customer_ID = ID;
}

entity orderdetail {
    key ID: Integer;
    orderDetails: String;

    customer_ID:Integer;  // its act as foreign key
}
// one to many  association  with out self
entity CustomerHome {
    key ID: Integer;
    name: String;

    addresses: Association to many Address
        on addresses.customers_ID = ID;
}

entity Address {
    key ID: Integer;
    city: String;
    street: String;

    customers_ID: Integer;
}



//with self
entity CustomerHome1 {
    key ID: Integer;
    name: String;

    addresses: Association to many Address1
        on addresses.customer = $self;
}

entity Address1 {
    key ID: Integer;
    city: String;
    street: String;

    customer: Association to CustomerHome1;
}

// many to many 
// one student can have many enrolled many course
// compostion is possible in many to many relationship
entity studentD{
    key ID:Integer;
    name:String;
    course: Association to many studentcourse on course.student=$self;
}

entity courseD{
    key ID:Integer;
    coursename:String;
    student: Association to  many studentcourse on student.course=$self;
}

entity studentcourse{
    key student:Association to studentD;
    key course:Association to courseD;
}