const db = require("../config/db");

async function getAllEnrollments(req, res) {
  try {
    const [rows] = await db.query(
      `SELECT e.*, 
              s.roll_number, 
              sub.subject_code, sub.subject_name
       FROM student_subject_enrollments e
       JOIN student_profiles s ON e.student_id = s.profile_id
       JOIN subjects sub ON e.subject_id = sub.subject_id`
    );
    res.json({ success: true, data: rows });
  } catch (err) {
    console.error("Error fetching enrollments:", err);
    res
      .status(500)
      .json({ success: false, message: "Failed to fetch enrollments" });
  }
}

module.exports = { getAllEnrollments };
