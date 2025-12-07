const express = require("express");
const { getAllFaculty } = require("../controllers/facultyController");

const router = express.Router();

router.get("/", getAllFaculty);

module.exports = router;
