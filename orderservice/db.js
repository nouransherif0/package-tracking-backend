const { Pool } = require("pg")
require("dotenv").config() 


// check if ssl is needed
const usessl = process.env.DATABASE_URL && process.env.DATABASE_URL.includes("sslmode=require") ;

const db = process.env.DATABASE_URL
  ? new Pool({
      connectionString: process.env.DATABASE_URL,
      ssl: usessl ? { rejectUnauthorized: false } : false
    })
  : new Pool({
      host: process.env.DBHOST || "localhost",
      port: process.env.DBPORT || 5432,
      user: process.env.DBUSER || "postgres",
      password: process.env.DBPASSWORD || "postgres",
      database: process.env.DBNAME || "packagetracking"
    }) ;


module.exports = db
