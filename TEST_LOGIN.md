# 🧪 Тестування входу та реєстрації

## Демо облікові записи

### Адміністратор
- **Username:** admin
- **Password:** admin123

## Тестування реєстрації

1. Відкрийте http://localhost:3000/register
2. Заповніть форму:
   - Ім'я користувача: testuser
   - Email: test@test.com
   - Пароль: test123
   - Підтвердження пароля: test123
3. Натисніть "Зареєструватися"
4. Має перенаправити на /login

## Тестування входу

1. Відкрийте http://localhost:3000/login
2. Введіть:
   - Ім'я користувача: admin
   - Пароль: admin123
3. Натисніть "Увійти"
4. Має перенаправити на /lectures

## Перевірка чи працює

### Методом 1: Через браузер
1. Запустіть сервер
2. Перейдіть на http://localhost:3000
3. Натисніть "Вхід" у навігації
4. Введіть admin / admin123
5. Перевірте чи перенаправляє на /lectures

### Методом 2: Через curl
```bash
# Тест логіну
curl -X POST http://localhost:3000/login \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "username=admin&password=admin123" \
  -v

# Тест реєстрації
curl -X POST http://localhost:3000/register \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "username=newuser&email=new@test.com&password=test123&confirmPassword=test123" \
  -v
```

## Можливі проблеми

### Проблема 1: Форма не відправляється
**Причина:** Відсутній body-parser middleware  
**Рішення:** Перевірте, що є:
```javascript
app.use(bodyParser.urlencoded({ extended: true }));
app.use(bodyParser.json());
```

### Проблема 2: Не зберігається сесія
**Причина:** Не налаштований express-session  
**Рішення:** Перевірте:
```javascript
app.use(session({
  secret: 'university-study-platform-secret-key-2025',
  resave: false,
  saveUninitialized: false,
  cookie: { maxAge: 24 * 60 * 60 * 1000 }
}));
```

### Проблема 3: Bcrypt не працює
**Причина:** Версія node.js або відсутній bcryptjs  
**Рішення:**
```bash
npm install bcryptjs --save
```

### Проблема 4: 404 при POST /login
**Причина:** Routes не налаштовані  
**Рішення:** Перевірте, що POST роути існують у server.js

## Діагностика

```bash
# Перевірити чи працює сервер
curl http://localhost:3000

# Перевірити чи доступна сторінка логіну
curl http://localhost:3000/login

# Перевірити чи POST працює
curl -X POST http://localhost:3000/login \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "username=admin&password=admin123" \
  -i
```

## Очікувані результати

### Успішний вхід:
- HTTP 302 Redirect
- Location: /lectures
- Set-Cookie: connect.sid=...

### Невірний пароль:
- HTTP 200 OK
- Рендер login.ejs з помилкою "Невірні дані для входу"

### Успішна реєстрація:
- HTTP 302 Redirect
- Location: /login
- Новий користувач доданий до Map

### Помилка реєстрації (паролі не співпадають):
- HTTP 200 OK
- Рендер register.ejs з помилкою "Паролі не співпадають"
