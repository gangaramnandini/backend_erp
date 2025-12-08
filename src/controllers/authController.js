const db = require("../config/db");
const jwt = require("jsonwebtoken");
const bcrypt = require("bcryptjs");
const crypto = require("crypto");

async function erpLogin(req, res) {
  try {
    const { institution_name, password } = req.body;
    
    // Verify institution credentials
    const [institutionRows] = await db.query(
      "SELECT * FROM institutions WHERE institution_name = ? AND is_active = 1",
      [institution_name]
    );
    
    if (institutionRows.length === 0) {
      return res.status(401).json({ success: false, message: "Invalid credentials" });
    }
    
    const institution = institutionRows[0];
    const isValidPassword = await bcrypt.compare(password, institution.password_hash);
    
    if (!isValidPassword) {
      return res.status(401).json({ success: false, message: "Invalid credentials" });
    }
    
    // Generate unique integration_id
    const integration_id = `int_${institution.institution_id}_${Date.now()}_${crypto.randomBytes(4).toString('hex')}`;
    
    // Generate JWT (expires in 1 year)
    const payload = {
      integration_id,
      institution_id: institution.institution_id,
      institution_name: institution.institution_name,
      iat: Math.floor(Date.now() / 1000),
      exp: Math.floor(Date.now() / 1000) + (365 * 24 * 60 * 60)
    };
    
    const access_token = jwt.sign(payload, process.env.JWT_SECRET || "your-secret-key");
    
    // Save token to database
    await db.query(
      `INSERT INTO erp_tokens (integration_id, access_token, institution_id, expires_at, created_at) 
       VALUES (?, ?, ?, DATE_ADD(NOW(), INTERVAL 1 YEAR), NOW())`,
      [integration_id, access_token, institution.institution_id]
    );
    
    res.json({
      success: true,
      integration_id,
      access_token,
      expires_at: new Date(Date.now() + 365 * 24 * 60 * 60 * 1000).toISOString()
    });
    
  } catch (error) {
    console.error("Login error:", error);
    res.status(500).json({ success: false, message: "Server error" });
  }
}

async function validateToken(req, res, next) {
  try {
    const authHeader = req.headers.authorization;
    const integrationId = req.headers['integration-id'];
    
    if (!authHeader || !integrationId) {
      return res.status(401).json({ success: false, message: "Missing token or integration_id" });
    }
    
    const token = authHeader.split(' ')[1];
    
    // Verify JWT
    const decoded = jwt.verify(token, process.env.JWT_SECRET || "your-secret-key");
    
    // Verify token exists in DB and not expired
    const [tokenRows] = await db.query(
      "SELECT * FROM erp_tokens WHERE integration_id = ? AND expires_at > NOW() AND revoked = 0",
      [integrationId]
    );
    
    if (tokenRows.length === 0) {
      return res.status(401).json({ success: false, message: "Invalid or expired token" });
    }
    
    // Update last used
    await db.query(
      "UPDATE erp_tokens SET last_used = NOW() WHERE integration_id = ?",
      [integrationId]
    );
    
    req.erp_integration_id = integrationId;
    req.erp_institution_id = tokenRows[0].institution_id;
    next();
    
  } catch (error) {
    console.error("Token validation error:", error);
    res.status(401).json({ success: false, message: "Token validation failed" });
  }
}

module.exports = { erpLogin, validateToken };
