// import ballerinax/mysql;
// import school_mgmt.src.types;
// import school_mgmt.db_client;

// public isolated class ClassService {
//     public function getAll() returns types:Class[]|error {
//         stream<types:Class, error> result =
//             db_client:dbClient->query("SELECT * FROM class");
//         return check result.toArray();
//     }

//     public function add(types:Class c) returns types:Class|error {
//         check db_client:dbClient->execute(
//             "INSERT INTO class (class_name) VALUES (?)", c.class_name);
//         return c;
//     }
// }


import ballerina/http;
import ballerina/sql;
//import ballerinax/mysql;
//import avinya_2025a/school_mgmt.db_client;
//import avinya_2025a/school_mgmt.types;

service /classes on new http:Listener(8080) {

    // CREATE Class
    resource function post .(Class classData) returns json|error {
        sql:ExecutionResult res = check dbClient->execute(
            `INSERT INTO class (class_name) VALUES (${classData.class_name})`
        );
        int|string? id = res.lastInsertId;
        if id is int {
            return { message: "Class created", class_id: id };
        }
        return error("Failed to insert class");
    }

    // READ All Classes
    resource function get .() returns Class[]|error {
        stream<Class, error?> result = dbClient->query(`SELECT * FROM class`);
        Class[] classes = [];
        check from Class c in result do {
            classes.push(c);
        };
        check result.close();
        return classes;
    }

    // READ by ID
    resource function get [int id]() returns Class|error {
        Class classRec = check dbClient->queryRow(
            `SELECT * FROM class WHERE class_id = ${id}`
        );
        return classRec;
    }

    // UPDATE
    resource function put [int id](Class classData) returns json|error {
        sql:ExecutionResult res = check dbClient->execute(
            `UPDATE class SET class_name = ${classData.class_name} WHERE class_id = ${id}`
        );
        if res.affectedRowCount > 0 {
            return { message: "Class updated", class_id: id };
        }
        return error("Failed to update class");
    }

    // DELETE
    resource function delete [int id]() returns json|error {
        sql:ExecutionResult res = check dbClient->execute(
            `DELETE FROM class WHERE class_id = ${id}`
        );
        if res.affectedRowCount > 0 {
            return { message: "Class deleted", class_id: id };
        }
        return error("Failed to delete class");
    }
}

