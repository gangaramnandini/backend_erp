const db = require("../config/db");

async function getAllExams(req, res) {
  try {
    const [rows] = await db.query(
      `SELECT e.*, s.subject_code, s.subject_name
       FROM exams e
       JOIN subjects s ON e.subject_id = s.subject_id`
    );
    res.json({ success: true, data: rows });
  } catch (err) {
    console.error("Error fetching exams:", err);
    res.status(500).json({ success: false, message: "Failed to fetch exams" });
  }
}

module.exports = { getAllExams };
