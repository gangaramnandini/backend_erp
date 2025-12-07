const db = require("../config/db");

async function getAllAlumni(req, res) {
  try {
    const [rows] = await db.query(
      `SELECT a.*, s.roll_number
       FROM alumni_master a
       JOIN student_profiles s ON a.student_id = s.profile_id`
    );
    res.json({ success: true, data: rows });
  } catch (err) {
    console.error("Error fetching alumni:", err);
    res.status(500).json({ success: false, message: "Failed to fetch alumni" });
  }
}

module.exports = { getAllAlumni };
