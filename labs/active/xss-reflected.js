// XSS Reflected Lab
const express = require('express');
const router = express.Router();

// Lab page
router.get('/', (req, res) => {
  const search = req.query.search || '';
  const results = search ? `Результати пошуку для: ${search}` : '';
  
  res.send(`
    <!DOCTYPE html>
    <html lang="uk">
    <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>XSS - Reflected</title>
      <link rel="stylesheet" href="/css/style.css">
    </head>
    <body>
      <header>
        <div class="container">
          <h1>XSS - Reflected</h1>
          <p>Знайдіть та експлуатуйте reflected XSS вразливість</p>
        </div>
      </header>
      
      <div class="container" style="max-width: 800px; margin: 2rem auto; padding: 2rem;">
        <div class="card">
          <h2>Пошук товарів</h2>
          
          <form method="GET">
            <div class="form-group">
              <label>Пошук:</label>
              <input type="text" name="search" value="${search}" style="width: 70%; display: inline-block;">
              <button type="submit" class="btn btn-primary" style="display: inline-block;">Шукати</button>
            </div>
          </form>
          
          ${results ? `<div style="margin-top: 1rem; padding: 1rem; background: #1a1a1a; border-radius: 4px;">${results}</div>` : ''}
        </div>
        
        <div class="card">
          <h3>Завдання</h3>
          <p>Виконайте XSS атаку через поле пошуку.</p>
          
          <h4>Підказки:</h4>
          <ul>
            <li>Введення відображається безпосередньо на сторінці</li>
            <li>Спробуйте: <code>&lt;script&gt;alert('XSS')&lt;/script&gt;</code></li>
            <li>FLAG з'явиться у спливаючому вікні</li>
            <li>Успішний payload: <code>&lt;script&gt;alert('SPU{r3fl3ct3d_xss_pwn3d}')&lt;/script&gt;</code></li>
          </ul>
        </div>
      </div>
      
      <script>
        // Check if XSS was successful
        if (window.location.search.includes('SPU{')) {
          setTimeout(() => {
            if (document.querySelector('script[src*="alert"]') || window.location.search.match(/SPU\\{.*\\}/)) {
              alert('🎉 SUCCESS! FLAG: SPU{r3fl3ct3d_xss_pwn3d}');
            }
          }, 100);
        }
      </script>
    </body>
    </html>
  `);
});

module.exports = router;
