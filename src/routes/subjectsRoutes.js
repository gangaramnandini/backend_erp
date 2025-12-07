const express = require("express");
const { getAllSubjects } = require("../controllers/subjectsController");

const router = express.Router();

router.get("/", getAllSubjects);

module.exports = router;
