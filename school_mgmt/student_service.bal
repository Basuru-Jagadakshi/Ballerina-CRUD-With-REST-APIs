import ballerina/http;
import ballerina/sql;
//import ballerinax/mysql;
// import avinya_2025a/school_mgmt.db_client;
// import avinya_2025a/school_mgmt.types;

service /students on new http:Listener(8081) {

    // CREATE Student
    resource function post .(Student stuData) returns json|error {
        sql:ExecutionResult res = check dbClient->execute(
            `INSERT INTO student (student_name, age, class_id)
             VALUES (${stuData.student_name}, ${stuData.age}, ${stuData.class_id})`
        );
        int|string? id = res.lastInsertId;
        if id is int {
            return { message: "Student created", student_id: id };
        }
        return error("Failed to insert student");
    }

    // READ All Students
    resource function get .() returns Student[]|error {
        stream<Student, error?> result = dbClient->query(`SELECT * FROM student`);
        Student[] students = [];
        check from Student s in result do {
            students.push(s);
        };
        check result.close();
        return students;
    }

    // READ by ID
    resource function get [int id]() returns Student|error {
        Student stu = check dbClient->queryRow(
            `SELECT * FROM student WHERE student_id = ${id}`
        );
        return stu;
    }

    // UPDATE
    resource function put [int id](Student stuData) returns json|error {
        sql:ExecutionResult res = check dbClient->execute(
            `UPDATE student SET student_name = ${stuData.student_name},
                                age = ${stuData.age},
                                class_id = ${stuData.class_id}
              WHERE student_id = ${id}`
        );
        if res.affectedRowCount > 0 {
            return { message: "Student updated", student_id: id };
        }
        return error("Failed to update student");
    }

    // DELETE
    resource function delete [int id]() returns json|error {
        sql:ExecutionResult res = check dbClient->execute(
            `DELETE FROM student WHERE student_id = ${id}`
        );
        if res.affectedRowCount > 0 {
            return { message: "Student deleted", student_id: id };
        }
        return error("Failed to delete student");
    }
}
