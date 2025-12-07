const db = require("../config/db");

async function getAllCourses(req, res) {
  try {
    const [rows] = await db.query(
      `SELECT c.*, d.name AS department_name, d.code AS department_code
       FROM courses c
       JOIN departments d ON c.department_id = d.department_id`
    );
    res.json({ success: true, data: rows });
  } catch (err) {
    console.error("Error fetching courses:", err);
    res.status(500).json({ success: false, message: "Failed to fetch courses" });
  }
}

module.exports = { getAllCourses };
