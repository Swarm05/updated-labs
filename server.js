const express = require('express');
const session = require('express-session');
const bodyParser = require('body-parser');
const cookieParser = require('cookie-parser');
const path = require('path');
const fs = require('fs-extra');
const { marked } = require('marked');
const bcrypt = require('bcryptjs');
const { exec } = require('child_process');

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(bodyParser.urlencoded({ extended: true }));
app.use(bodyParser.json());
app.use(cookieParser());
app.use(express.static('public'));
app.use(session({
  secret: process.env.SESSION_SECRET || 'university-study-platform-secret-key-2025',
  resave: false,
  saveUninitialized: false,
  cookie: { 
    maxAge: 24 * 60 * 60 * 1000, // 24 години
    httpOnly: true,
    secure: process.env.NODE_ENV === 'production' ? false : false, // Railway uses HTTP proxy
    sameSite: 'lax'
  }
}));

// View engine
app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));

// In-memory user storage (замінити на БД у продакшені)
const users = new Map();
// Адмін за замовчуванням
const adminHash = bcrypt.hashSync('admin123', 10);
users.set('admin', {
  username: 'admin',
  password: adminHash,
  email: 'admin@university.ua',
  role: 'admin'
});

// Активні лабораторії
const activeLabs = new Map();

// Load lab implementations - with error handling
const labImplementations = {};
const labFiles = [
  'sql-injection-basic',
  'sql-injection-union',
  'xss-reflected',
  'xss-stored',
  'auth-bypass',
  'csrf-basic',
  'csrf-token-bypass',
  'command-injection'
];

labFiles.forEach(labId => {
  try {
    // Use explicit path with .js extension for better Docker compatibility
    // Use absolute path resolution to avoid issues with relative paths in Docker
    const labPath = path.resolve(__dirname, 'labs', 'active', `${labId}.js`);
    
    // Check if file exists before requiring
    if (fs.existsSync(labPath)) {
      // Use absolute path for require to ensure consistency across environments
      labImplementations[labId] = require(labPath);
      console.log(`[OK] Loaded lab: ${labId}`);
      // Auto-activate all loaded labs
      activeLabs.set(labId, {
        id: labId,
        startTime: new Date(),
        status: 'running'
      });
    } else {
      console.log(`[WARNING] Lab file not found: ${labPath}`);
    }
  } catch (e) {
    console.error(`[ERROR] Failed to load lab (${labId}):`, e.message);
    if (e.code === 'MODULE_NOT_FOUND') {
      console.error(`[ERROR] Module/dependency not found - check if all npm packages are installed`);
    }
    if (e.stack) {
      console.error(`[ERROR] Stack: ${e.stack.split('\n').slice(0, 3).join('\n')}`);
    }
  }
});

// Middleware для перевірки автентифікації
function requireAuth(req, res, next) {
  if (req.session && req.session.user) {
    next();
  } else {
    res.redirect('/login');
  }
}

// Головна сторінка
app.get('/', (req, res) => {
  res.render('index', { 
    user: req.session.user || null,
    title: 'Головна'
  });
});

// Реєстрація
app.get('/register', (req, res) => {
  res.render('register', { 
    user: req.session.user || null,
    error: null,
    title: 'Реєстрація'
  });
});

app.post('/register', async (req, res) => {
  const { username, email, password, confirmPassword } = req.body;
  
  if (password !== confirmPassword) {
    return res.render('register', { 
      user: null,
      error: 'Паролі не співпадають',
      title: 'Реєстрація'
    });
  }
  
  if (users.has(username)) {
    return res.render('register', { 
      user: null,
      error: 'Користувач вже існує',
      title: 'Реєстрація'
    });
  }
  
  const hashedPassword = await bcrypt.hash(password, 10);
  users.set(username, {
    username,
    email,
    password: hashedPassword,
    role: 'user'
  });
  
  res.redirect('/login');
});

// Вхід
app.get('/login', (req, res) => {
  res.render('login', { 
    user: req.session.user || null,
    error: null,
    title: 'Вхід'
  });
});

app.post('/login', async (req, res) => {
  const { username, password } = req.body;
  const user = users.get(username);
  
  if (!user || !(await bcrypt.compare(password, user.password))) {
    return res.render('login', { 
      user: null,
      error: 'Невірні дані для входу',
      title: 'Вхід'
    });
  }
  
  req.session.user = {
    username: user.username,
    email: user.email,
    role: user.role
  };
  
  res.redirect('/lectures');
});

// Вихід
app.get('/logout', (req, res) => {
  req.session.destroy();
  res.redirect('/');
});

// Лекції
app.get('/lectures', requireAuth, async (req, res) => {
  const lecturesDir = path.join(__dirname, 'lectures');
  const lectures = [];
  
  try {
    const files = await fs.readdir(lecturesDir);
    for (const file of files) {
      if (file.endsWith('.md')) {
        const content = await fs.readFile(path.join(lecturesDir, file), 'utf-8');
        const lines = content.split('\n');
        const title = lines[0].replace('#', '').trim();
        lectures.push({
          id: file.replace('.md', ''),
          title,
          filename: file
        });
      }
    }
  } catch (err) {
    console.error('Помилка читання лекцій:', err);
  }
  
  res.render('lectures', { 
    user: req.session.user,
    lectures,
    title: 'Лекції'
  });
});

// Перегляд лекції
app.get('/lectures/:id', requireAuth, async (req, res) => {
  const lectureFile = path.join(__dirname, 'lectures', `${req.params.id}.md`);
  
  try {
    const content = await fs.readFile(lectureFile, 'utf-8');
    const html = marked(content);
    
    res.render('lecture-view', { 
      user: req.session.user,
      content: html,
      title: req.params.id
    });
  } catch (err) {
    res.status(404).send('Лекцію не знайдено');
  }
});

// Лабораторні роботи
app.get('/labs', requireAuth, async (req, res) => {
  const labsDir = path.join(__dirname, 'labs/definitions');
  const labs = [];
  
  try {
    const files = await fs.readdir(labsDir);
    for (const file of files) {
      if (file.endsWith('.json')) {
        const content = await fs.readFile(path.join(labsDir, file), 'utf-8');
        const lab = JSON.parse(content);
        const labInstance = activeLabs.get(lab.id);
        lab.active = !!labInstance;
        lab.port = labInstance ? labInstance.port : null;
        labs.push(lab);
      }
    }
  } catch (err) {
    console.error('Помилка читання лабораторних:', err);
  }
  
  res.render('labs', { 
    user: req.session.user || null,
    labs,
    title: 'Лабораторні роботи'
  });
});

// No external Docker mapping - labs run within study-platform-university
// Each lab definition contains its own implementation

// Запуск лабораторної - just marks as active, lab content served by this app
app.post('/labs/:id/start', requireAuth, async (req, res) => {
  const labId = req.params.id;
  const labFile = path.join(__dirname, 'labs/definitions', `${labId}.json`);
  
  try {
    const content = await fs.readFile(labFile, 'utf-8');
    const lab = JSON.parse(content);
    
    // Create active lab instance (no external Docker needed)
    const labInstance = {
      id: labId,
      userId: req.session.user.username,
      startTime: new Date(),
      status: 'running'
    };
    
    activeLabs.set(labId, labInstance);
    
    res.json({ 
      success: true, 
      message: `Лабораторію "${lab.title}" запущено`
    });
  } catch (err) {
    console.error('Lab start error:', err);
    res.json({ 
      success: false, 
      message: 'Помилка запуску лабораторії' 
    });
  }
});

// Зупинка лабораторної
app.post('/labs/:id/stop', requireAuth, (req, res) => {
  const labId = req.params.id;
  
  if (activeLabs.has(labId)) {
    activeLabs.delete(labId);
    res.json({ 
      success: true, 
      message: 'Лабораторію зупинено' 
    });
  } else {
    res.json({ 
      success: false, 
      message: 'Лабораторія не запущена' 
    });
  }
});

// Перегляд лабораторної
app.get('/labs/:id', requireAuth, async (req, res) => {
  const labFile = path.join(__dirname, 'labs/definitions', `${req.params.id}.json`);
  
  try {
    const content = await fs.readFile(labFile, 'utf-8');
    const lab = JSON.parse(content);
    const labInstance = activeLabs.get(lab.id);
    lab.active = !!labInstance;
    lab.port = labInstance ? labInstance.port : null;
    
    res.render('lab-view', { 
      user: req.session.user || null,
      lab,
      title: lab.title
    });
  } catch (err) {
    res.status(404).send('Лабораторну роботу не знайдено');
  }
});

// Mount lab implementations with session middleware
// Labs need access to session, so we mount them after session middleware
Object.keys(labImplementations).forEach(labId => {
  // Mount with session support - labs can access req.session
  app.use(`/lab-content/${labId}`, labImplementations[labId]);
  console.log(`[OK] Mounted lab: ${labId} at /lab-content/${labId}`);
});

// Запуск сервера
// Listen on 0.0.0.0 for Docker/Railway compatibility
const HOST = process.env.HOST || '0.0.0.0';
app.listen(PORT, HOST, () => {
  console.log(`Навчальна платформа університету запущена на http://${HOST}:${PORT}`);
  console.log(`Адмін: username=admin, password=admin123`);
  console.log(`Активні лабораторії: ${Object.keys(labImplementations).length}`);
});
