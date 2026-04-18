using { demo.student as db  } from '../db/eventScehma';

service student {
    entity Students as projection on db.Students;
    entity  Course  as projection on db.Course;
    entity  studentCourse  as projection on db.studentCourse;
}
