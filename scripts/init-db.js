const fs = require("fs");
const path = require("path");
const mysql = require("mysql2/promise");
require("dotenv").config();

async function initDB() {
    const schemaPath = path.join(__dirname, "../../db/schema.sql");
    console.log("Reading schema from:", schemaPath);

    const schemaSql = fs.readFileSync(schemaPath, "utf8");

    // Remove comments and split by semicolon
    // Note: This is a basic splitter. Complex SQL with semicolons in strings might fail, 
    // but schema.sql looks standard.
    const statements = schemaSql
        .split(";")
        .map((s) => s.trim())
        .filter((s) => s.length > 0);

    const connection = await mysql.createConnection({
        host: process.env.DB_HOST,
        port: process.env.DB_PORT,
        user: process.env.DB_USER,
        password: process.env.DB_PASS,
        database: process.env.DB_NAME,
        ssl: process.env.DB_SSL === "true" ? { rejectUnauthorized: true } : undefined,
        multipleStatements: true, // Allow multiple statements if needed, though we loop
    });

    console.log("Connected to database at", process.env.DB_HOST);

    try {
        for (const statement of statements) {
            // Skip SET FOREIGN_KEY_CHECKS lines if we want, or just run them.
            // We'll run them.
            // console.log("Executing:", statement.substring(0, 50) + "...");
            await connection.query(statement);
        }
        console.log("✅ Database initialized successfully!");
    } catch (err) {
        console.error("❌ Error initializing database:", err);
    } finally {
        await connection.end();
    }
}

initDB();
