const express = require("express");

const usersRoutes = require("./routes/usersRoutes");
const departmentsRoutes = require("./routes/departmentsRoutes");
const facultyRoutes = require("./routes/facultyRoutes");
const studentsRoutes = require("./routes/studentsRoutes");
const coursesRoutes = require("./routes/coursesRoutes");
const subjectsRoutes = require("./routes/subjectsRoutes");
const enrollmentsRoutes = require("./routes/enrollmentsRoutes");
const examsRoutes = require("./routes/examsRoutes");
const marksRoutes = require("./routes/marksRoutes");
const placementsRoutes = require("./routes/placementsRoutes");
const placementStatsRoutes = require("./routes/placementStatsRoutes");
const alumniRoutes = require("./routes/alumniRoutes");
const authRoutes = require('./routes/auth');
const { validateToken } = require("./controllers/authController");

const app = express();

app.use(express.json());

// Simple health check
app.get("/", (req, res) => {
  res.json({ message: "ERP Backend API is running" });
});

// ... your existing routes
app.use("/api/auth", authRoutes);

// Protect ALL ERP APIs with token validation
app.use("/api/users", validateToken, usersRoutes);
app.use("/api/departments", validateToken, departmentsRoutes);
app.use("/api/faculty", validateToken, facultyRoutes);
app.use("/api/students", validateToken, studentsRoutes);
app.use("/api/courses", validateToken, coursesRoutes);
app.use("/api/subjects", validateToken, subjectsRoutes);
app.use("/api/enrollments", validateToken, enrollmentsRoutes);
app.use("/api/exams", validateToken, examsRoutes);
app.use("/api/marks", validateToken, marksRoutes);
app.use("/api/placements", validateToken, placementsRoutes);
app.use("/api/placement-stats", validateToken, placementStatsRoutes);
app.use("/api/alumni", validateToken, alumniRoutes);
module.exports = app;