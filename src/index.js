// src/index.js
const express = require('express');
const { pool } = require('../server/config/db');

const app = express();
const PORT = process.env.PORT || 3001;

app.use(express.json());

// Health-check endpoint to verify MySQL pool connectivity
app.get('/api/health-db', (req, res) => {
  pool.query('SELECT 1 AS healthy', (err, results) => {
    if (err) {
      return res.status(500).json({
        status: 'error',
        database: 'disconnected',
        error: err.message || err.code || 'Unable to connect to MySQL'
      });
    }

    return res.status(200).json({
      status: 'ok',
      database: 'connected',
      result: results
    });
  });
});

app.listen(PORT, () => {
  console.log(`Stretch Armstrong service listening on port ${PORT}`);
});
