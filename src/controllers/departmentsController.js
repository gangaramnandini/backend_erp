const db = require("../config/db");

async function getAllDepartments(req, res) {
  try {
    const [rows] = await db.query("SELECT * FROM departments");
    res.json({ success: true, data: rows });
  } catch (err) {
    console.error("Error fetching departments:", err);
    res
      .status(500)
      .json({ success: false, message: "Failed to fetch departments" });
  }
}

module.exports = { getAllDepartments };
