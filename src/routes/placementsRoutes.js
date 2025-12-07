const express = require("express");
const { getAllPlacements } = require("../controllers/placementsController");

const router = express.Router();

router.get("/", getAllPlacements);

module.exports = router;
