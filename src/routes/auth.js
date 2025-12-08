const express = require('express');
const router = express.Router();
const { erpLogin } = require('../controllers/authController');

router.post('/login', erpLogin);

module.exports = router;
