// SQL Injection Basic Lab - Login Bypass
const express = require('express');
const router = express.Router();
const sqlite3 = require('sqlite3').verbose();
const path = require('path');

// Create in-memory database
const db = new sqlite3.Database(':memory:');

// Initialize database
db.serialize(() => {
  db.run(`CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    username TEXT,
    password TEXT,
    role TEXT
  )`);
  
  db.run(`INSERT INTO users (username, password, role) VALUES 
    ('admin', 'super_secret_password_123', 'admin'),
    ('user', 'password123', 'user'),
    ('guest', 'guest', 'guest')`);
});

// Lab page
router.get('/', (req, res) => {
  res.send(`
    <!DOCTYPE html>
    <html lang="uk">
    <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>SQL Injection - Login Bypass</title>
      <link rel="stylesheet" href="/css/style.css">
    </head>
    <body>
      <header>
        <div class="container">
          <h1>SQL Injection - Login Bypass</h1>
          <p>Спробуйте обійти автентифікацію за допомогою SQL ін'єкції</p>
        </div>
      </header>
      
      <div class="container" style="max-width: 600px; margin: 2rem auto; padding: 2rem;">
        <div class="card">
          <h2>Вхід в систему</h2>
          ${req.session.labMessage ? `<div class="alert alert-${req.session.labSuccess ? 'success' : 'danger'}">${req.session.labMessage}</div>` : ''}
          
          <form method="POST" action="/lab-content/sql-injection-basic/login">
            <div class="form-group">
              <label>Ім'я користувача:</label>
              <input type="text" name="username" required>
            </div>
            
            <div class="form-group">
              <label>Пароль:</label>
              <input type="password" name="password" required>
            </div>
            
            <button type="submit" class="btn btn-primary">Увійти</button>
          </form>
        </div>
        
        <div class="card">
          <h3>Завдання</h3>
          <p>Використайте SQL ін'єкцію для входу як адміністратор без знання пароля.</p>
          
          <h4>Підказки:</h4>
          <ul>
            <li>SQL запит: <code>SELECT * FROM users WHERE username = '$username' AND password = '$password'</code></li>
            <li>Спробуйте додати коментар SQL: <code>--</code></li>
            <li>Що станеться якщо username буде: <code>admin'--</code> ?</li>
          </ul>
        </div>
      </div>
    </body>
    </html>
  `);
  delete req.session.labMessage;
  delete req.session.labSuccess;
});

// Login handler - VULNERABLE to SQL injection
router.post('/login', (req, res) => {
  const { username, password } = req.body;
  
  // VULNERABLE: String concatenation
  const query = `SELECT * FROM users WHERE username = '${username}' AND password = '${password}'`;
  
  console.log('Executing query:', query);
  
  db.get(query, (err, row) => {
    if (err) {
      req.session.labMessage = 'SQL Error: ' + err.message;
      req.session.labSuccess = false;
      return res.redirect('/lab-content/sql-injection-basic');
    }
    
    if (row) {
      if (row.role === 'admin') {
        req.session.labMessage = `🎉 SUCCESS! Ви увійшли як ${row.username}! FLAG: SPU{sql_1nj3ct10n_byp4ss}`;
        req.session.labSuccess = true;
      } else {
        req.session.labMessage = `Ви увійшли як ${row.username}, але вам потрібен обліковий запис адміністратора!`;
        req.session.labSuccess = false;
      }
    } else {
      req.session.labMessage = 'Невірне ім\'я користувача або пароль';
      req.session.labSuccess = false;
    }
    
    res.redirect('/lab-content/sql-injection-basic');
  });
});

module.exports = router;
