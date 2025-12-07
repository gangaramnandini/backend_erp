const express = require("express");
const { getAllMarks } = require("../controllers/marksController");

const router = express.Router();

router.get("/", getAllMarks);

module.exports = router;
