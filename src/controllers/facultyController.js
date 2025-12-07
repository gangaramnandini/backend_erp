const db = require("../config/db");

async function getAllFaculty(req, res) {
  try {
    const [rows] = await db.query("SELECT * FROM faculty_profiles");
    res.json({ success: true, data: rows });
  } catch (err) {
    console.error("Error fetching faculty:", err);
    res.status(500).json({ success: false, message: "Failed to fetch faculty" });
  }
}

module.exports = { getAllFaculty };
