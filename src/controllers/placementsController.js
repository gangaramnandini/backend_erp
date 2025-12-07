const db = require("../config/db");

async function getAllPlacements(req, res) {
  try {
    const [rows] = await db.query(
      `SELECT p.*, s.roll_number
       FROM placement_records p
       JOIN student_profiles s ON p.student_id = s.profile_id`
    );
    res.json({ success: true, data: rows });
  } catch (err) {
    console.error("Error fetching placements:", err);
    res
      .status(500)
      .json({ success: false, message: "Failed to fetch placements" });
  }
}

module.exports = { getAllPlacements };
