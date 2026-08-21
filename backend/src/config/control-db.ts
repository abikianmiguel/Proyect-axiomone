import mysql from 'mysql2/promise';
import dotenv from 'dotenv';

dotenv.config();

export const controlPool = mysql.createPool({
  host: process.env.DB_HOST,
  port: Number(process.env.DB_PORT || 3306),
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.CONTROL_DB_NAME || 'axiomone_control',

  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
});
