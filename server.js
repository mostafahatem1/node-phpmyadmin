const express = require('express');
const mysql = require('mysql2/promise');
const bodyParser = require('body-parser');
const cors = require('cors');
const path = require('path');

const app = express();
app.use(cors());
app.use(bodyParser.json());
app.use(express.static(path.join(__dirname, 'public')));

let connection = null;

app.post('/api/login', async (req, res) => {
  const { user, password } = req.body;
  try {
    connection = await mysql.createConnection({
      host: 'localhost',
      user,
      password,
    });

    await connection.query('SELECT 1'); 
    res.json({ success: true, message: 'Connected successfully' });
  } catch (err) {
    connection = null;
    res.status(500).json({ success: false, message: err.message });
  }
});

app.get('/api/databases', async (req, res) => {
  if (!connection) return res.status(401).json({ message: 'Not connected' });
  try {
    const [rows] = await connection.query('SHOW DATABASES');
    res.json(rows.map(r => r.Database));
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

app.post('/api/databases', async (req, res) => {
  if (!connection) return res.status(401).json({ message: 'Not connected' });
  const { dbName } = req.body;
  try {
    await connection.query(`CREATE DATABASE ${dbName}`);
    res.json({ success: true, message: `Database '${dbName}' created successfully.` });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
});

app.get('/api/users', async (req, res) => {
  if (!connection) return res.status(401).json({ message: 'Not connected' });
  try {
    const [rows] = await connection.query('SELECT User, Host FROM mysql.user');
    res.json(rows);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

app.post('/api/users', async (req, res) => {
  if (!connection) return res.status(401).json({ message: 'Not connected' });
  const { username, password } = req.body;
  try {
    await connection.query(`CREATE USER '${username}'@'localhost' IDENTIFIED BY '${password}'`);
    res.json({ success: true, message: `User '${username}' created successfully.` });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
});

app.get('/api/tables', async (req, res) => {
  const { db } = req.query;
  if (!db) return res.status(400).json({ message: 'Database name required' });

  try {
    const [rows] = await connection.query(`SHOW TABLES FROM \`${db}\``);
    const tables = rows.map(row => Object.values(row)[0]);
    res.json(tables);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

app.post('/api/tables', async (req, res) => {
  const { dbName, tableName, columns } = req.body;
  if (!dbName || !tableName || !columns)
    return res.status(400).json({ message: 'Missing data' });

  try {
    await connection.query(`USE \`${dbName}\``);
    await connection.query(`CREATE TABLE \`${tableName}\` (${columns})`);
    res.json({ message: `Table ${tableName} created in ${dbName}` });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});


const PORT = 3000;
app.listen(PORT, () => console.log(`Server running on http://localhost:${PORT}`));
