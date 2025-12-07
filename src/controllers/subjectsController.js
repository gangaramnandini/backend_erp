const db = require("../config/db");

async function getAllSubjects(req, res) {
  try {
    const [rows] = await db.query(
      `SELECT s.*, c.course_name, c.course_code, d.name AS department_name
       FROM subjects s
       JOIN courses c ON s.course_id = c.course_id
       JOIN departments d ON s.department_id = d.department_id`
    );
    res.json({ success: true, data: rows });
  } catch (err) {
    console.error("Error fetching subjects:", err);
    res.status(500).json({ success: false, message: "Failed to fetch subjects" });
  }
}

module.exports = { getAllSubjects };
