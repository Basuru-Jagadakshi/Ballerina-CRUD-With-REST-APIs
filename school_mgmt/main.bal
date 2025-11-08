//import ballerina/io;
import ballerina/log;
//import ballerina/sql;
//import avinya_2025a/school_mgmt.db; // change according to your package name

public function main() returns error? {

     log:printInfo("✅ School Management REST API running on port 8080...");

    // io:println("Testing DB connection...");

    // sql:ParameterizedQuery selectQuery = `SELECT * FROM student`;
    // stream<record{}, error?> resultStream = dbClient->query(selectQuery);

    // // Convert stream to JSON manually (2201.8.7 compatible)
    // anydata[] resultArray = [];
    // check from record{} row in resultStream
    //     do {
    //         resultArray.push(row);
    //     };
    // json result = <json>resultArray;

    // io:println("Result: ", result.toJsonString());
    // io:println("✅ Connected successfully!");
}
