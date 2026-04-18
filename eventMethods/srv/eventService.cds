using {demo.student.db as db} from '../db/eventSchema';

service eventHandler{
    entity student as projection on db.Students;

    entity course as projection on db.Course;

    entity studentCourse as projection on db.studentCourse;
}
