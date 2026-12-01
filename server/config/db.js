// server/config/db.js
const mysql = require('mysql2');

const dbConfig = {
  host: process.env.DB_HOST || 'localhost',
  port: Number(process.env.DB_PORT) || 3306,
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || '', // Set DB_PASSWORD in local env if needed
  database: process.env.DB_NAME || 'stretch_armstrong_db',
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0
};

// createPool keeps a reusable set of MySQL connections ready for Express routes
const pool = mysql.createPool(dbConfig);

module.exports = {
  dbConfig,
  pool
};
