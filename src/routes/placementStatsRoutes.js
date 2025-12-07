const express = require("express");
const { getAllPlacementStats } = require("../controllers/placementStatsController");

const router = express.Router();

router.get("/", getAllPlacementStats);

module.exports = router;
