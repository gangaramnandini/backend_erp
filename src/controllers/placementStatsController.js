const db = require("../config/db");

async function getAllPlacementStats(req, res) {
  try {
    const [rows] = await db.query(
      `SELECT ps.*, d.name AS department_name, d.code AS department_code
       FROM placement_stats ps
       JOIN departments d ON ps.department_id = d.department_id`
    );
    res.json({ success: true, data: rows });
  } catch (err) {
    console.error("Error fetching placement stats:", err);
    res
      .status(500)
      .json({ success: false, message: "Failed to fetch placement stats" });
  }
}

module.exports = { getAllPlacementStats };
