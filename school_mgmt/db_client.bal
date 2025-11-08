// import ballerinax/mysql;
// import ballerinax/mysql.driver as _;
// import ballerina/sql;

import ballerinax/mysql;
import ballerinax/mysql.driver as _;



// configurable string HOST = ?;
// configurable string USER = ?;
// configurable string PASSWORD = ?;
// configurable int PORT = ?;
// configurable string DATABASE = ?;

// final mysql:Client dbClient = check new(
//     host=HOST,
//     user=USER,
//     password=PASSWORD,
//     port=PORT,
//     database=DATABASE
// );


configurable string dbHost = ?;
configurable int dbPort = ?;
configurable string dbUser = ?;
configurable string dbPassword = ?;
configurable string dbName = ?;

public final mysql:Client dbClient = check new (
    host= dbHost,
    port= dbPort,
    user= dbUser,
    password= dbPassword,
    database= dbName
);