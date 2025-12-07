const db = require("../config/db");

async function getAllMarks(req, res) {
  try {
    const [rows] = await db.query(
      `SELECT m.*, 
              s.roll_number,
              e.exam_code, e.exam_name
       FROM marks_grades m
       JOIN student_profiles s ON m.student_id = s.profile_id
       JOIN exams e ON m.exam_id = e.exam_id`
    );
    res.json({ success: true, data: rows });
  } catch (err) {
    console.error("Error fetching marks:", err);
    res.status(500).json({ success: false, message: "Failed to fetch marks" });
  }
}

module.exports = { getAllMarks };
