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

const app = express();

app.use(express.json());

// Simple health check
app.get("/", (req, res) => {
  res.json({ message: "ERP Backend API is running" });
});

// Mount APIs
app.use("/api/users", usersRoutes);
app.use("/api/departments", departmentsRoutes);
app.use("/api/faculty", facultyRoutes);
app.use("/api/students", studentsRoutes);
app.use("/api/courses", coursesRoutes);
app.use("/api/subjects", subjectsRoutes);
app.use("/api/enrollments", enrollmentsRoutes);
app.use("/api/exams", examsRoutes);
app.use("/api/marks", marksRoutes);
app.use("/api/placements", placementsRoutes);
app.use("/api/placement-stats", placementStatsRoutes);
app.use("/api/alumni", alumniRoutes);

module.exports = app;
