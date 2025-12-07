const db = require("../config/db");

// Get all students
async function getAllStudents(req, res) {
  try {
    // Join with users table to get names
    const query = `
      SELECT sp.*, u.first_name, u.last_name, u.email 
      FROM student_profiles sp
      JOIN users u ON sp.user_id = u.user_id
    `;
    const [rows] = await db.query(query);
    res.json({ success: true, data: rows });
  } catch (err) {
    console.error("Error fetching students:", err);
    res.status(500).json({ success: false, message: "Failed to fetch students" });
  }
}

module.exports = { getAllStudents };
