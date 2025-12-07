const db = require("../config/db");

// Get all users
async function getAllUsers(req, res) {
  try {
    const [rows] = await db.query("SELECT * FROM users");
    res.json({ success: true, data: rows });
  } catch (err) {
    console.error("Error fetching users:", err);
    res.status(500).json({ success: false, message: "Failed to fetch users" });
  }
}

module.exports = { getAllUsers };
