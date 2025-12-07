const express = require("express");
const { getAllEnrollments } = require("../controllers/enrollmentsController");

const router = express.Router();

router.get("/", getAllEnrollments);

module.exports = router;
