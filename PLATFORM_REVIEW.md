# Огляд навчальної платформи університету

**Дата огляду:** 26 листопада 2025

## ✅ Підтверджено: Існуючі лекції

**Кількість лекцій:** 14 окремих файлів
**Формат:** Markdown (.md), динамічно конвертуються в HTML

| № | Файл лекції | Тема |
|---|-------------|------|
| 1 | api-testing-complete.md | Тестування API |
| 2 | authentication-complete.md | Автентифікація |
| 3 | clickjacking-complete.md | Clickjacking |
| 4 | command-injection-complete.md | Command Injection |
| 5 | csrf-complete.md | CSRF |
| 6 | file-upload-complete.md | File Upload |
| 7 | graphql-api-vulnerabilities-complete.md | GraphQL |
| 8 | http-host-header-attacks-complete.md | HTTP Host Header |
| 9 | http-request-smuggling-complete.md | HTTP Request Smuggling |
| 10 | information-disclosure-complete.md | Information Disclosure |
| 11 | insecure-deserialization-complete.md | Insecure Deserialization |
| 12 | jwt-attacks-complete.md | JWT Attacks |
| 13 | llm-attacks-complete.md | LLM Attacks |
| 14 | nosql-injection-complete.md | NoSQL Injection |

### ✓ Кожна лекція має окремий HTML файл
**Статус:** ПІДТВЕРДЖЕНО
- Markdown файли автоматично конвертуються в HTML через бібліотеку `marked`
- Кожна лекція доступна за URL `/lectures/:id`
- Окремий перегляд через `lecture-view.ejs`

---

## ⚠️ КРИТИЧНІ ПРОБЛЕМИ: Відсутні лекції

### ❌ Відсутні лекції для існуючих лабораторних

**Проблема:** Є лабораторні роботи БЕЗ відповідних лекцій!

| Лабораторна робота | Відсутня лекція | Пріоритет |
|-------------------|----------------|-----------|
| sql-injection-basic.json | sql-injection-complete.md | 🔴 ВИСОКИЙ |
| sql-injection-union.json | sql-injection-complete.md | 🔴 ВИСОКИЙ |
| xss-reflected.json | xss-complete.md | 🔴 ВИСОКИЙ |
| xss-stored.json | xss-complete.md | 🔴 ВИСОКИЙ |

**Рекомендація:** Створити дві нові лекції:
1. **sql-injection-complete.md** - Детальна лекція про SQL ін'єкції
2. **xss-complete.md** - Повна лекція про Cross-Site Scripting

---

## 📊 Структура платформи

### Наявні вкладки/розділи
**Статус:** ЧАСТКОВО ПІДТВЕРДЖЕНО

Поточна навігація:
- ✅ **Головна** (/)
- ✅ **Лекції** (/lectures) 
- ✅ **Лабораторні** (/labs)
- ✅ **Вхід/Реєстрація** (для неавторизованих)

### ⚠️ Проблема: Відсутня категоризація лекцій

**Поточний стан:**
- Всі 14 лекцій відображаються в одному списку без розділів
- Немає групування за категоріями (Beginner/Intermediate/Advanced)
- Немає групування за типом вразливості

**Рекомендація:** Додати категорії:

#### Запропонована структура розділів:

**1. Основи веб-безпеки (Початковий рівень)**
- SQL Injection (ВІДСУТНЯ - потрібно створити)
- XSS (ВІДСУТНЯ - потрібно створити)
- Authentication
- CSRF
- Information Disclosure

**2. Ін'єкційні атаки (Середній рівень)**
- Command Injection
- NoSQL Injection
- Server-Side Template Injection (можна додати)

**3. API і сучасні технології (Просунутий рівень)**
- API Testing
- GraphQL Vulnerabilities
- JWT Attacks

**4. Експертний рівень**
- HTTP Request Smuggling
- HTTP Host Header Attacks
- Insecure Deserialization
- LLM Attacks

**5. Клієнтські атаки**
- Clickjacking
- DOM-based vulnerabilities (можна додати до XSS лекції)

**6. Завантаження файлів**
- File Upload Vulnerabilities

---

## 🧪 Співставлення лекцій та лабораторних

### ✅ Лабораторні з відповідними лекціями

| Лабораторна | Лекція | Статус |
|-------------|--------|--------|
| auth-bypass.json | authentication-complete.md | ✅ OK |
| command-injection.json | command-injection-complete.md | ✅ OK |
| csrf-basic.json | csrf-complete.md | ✅ OK |
| csrf-token-bypass.json | csrf-complete.md | ✅ OK |

### ❌ Лабораторні БЕЗ лекцій

| Лабораторна | Потрібна лекція | Дія |
|-------------|----------------|-----|
| sql-injection-basic.json | sql-injection-complete.md | СТВОРИТИ |
| sql-injection-union.json | sql-injection-complete.md | СТВОРИТИ |
| xss-reflected.json | xss-complete.md | СТВОРИТИ |
| xss-stored.json | xss-complete.md | СТВОРИТИ |

### 🔍 Лекції БЕЗ лабораторних

| Лекція | Потрібна лабораторна | Пріоритет |
|--------|---------------------|-----------|
| api-testing-complete.md | api-vulnerabilities.json | Середній |
| clickjacking-complete.md | clickjacking-basic.json | Низький |
| file-upload-complete.md | file-upload-bypass.json | Високий |
| graphql-api-vulnerabilities-complete.md | graphql-injection.json | Середній |
| http-host-header-attacks-complete.md | host-header-poisoning.json | Низький |
| http-request-smuggling-complete.md | request-smuggling.json | Низький |
| information-disclosure-complete.md | info-leak.json | Середній |
| insecure-deserialization-complete.md | deserialization-rce.json | Середній |
| jwt-attacks-complete.md | jwt-bypass.json | Високий |
| llm-attacks-complete.md | llm-prompt-injection.json | Низький |
| nosql-injection-complete.md | nosql-bypass.json | Високий |

---

## 🎯 Перевірка: Чи можна розв'язати лабораторні тільки технікамизі своєї лекції?

### Перевірені лабораторні:

#### 1. auth-bypass.json
**Лекція:** authentication-complete.md
**Завдання:** Обхід автентифікації через брутфорс або іншу техніку
**Техніки з лекції:** Username enumeration, брутфорс, rate limiting bypass
**Статус:** ✅ **МОЖНА РОЗВ'ЯЗАТИ** - Лекція покриває всі необхідні техніки

#### 2. command-injection.json
**Лекція:** command-injection-complete.md
**Завдання:** Виконання системних команд через ін'єкцію
**Техніки з лекції:** OS command injection, обхід фільтрів
**Статус:** ✅ **МОЖНА РОЗВ'ЯЗАТИ** - Повністю покрито лекцією

#### 3. csrf-basic.json
**Лекція:** csrf-complete.md
**Завдання:** CSRF атака для зміни email
**Техніки з лекції:** CSRF токени, SameSite cookies
**Статус:** ✅ **МОЖНА РОЗВ'ЯЗАТИ** - Базова CSRF техніка в лекції

#### 4. csrf-token-bypass.json
**Лекція:** csrf-complete.md
**Завдання:** Обхід CSRF токенів
**Техніки з лекції:** Обхід валідації токенів, session fixation
**Статус:** ⚠️ **ПОТРЕБУЄ ПЕРЕВІРКИ** - Потрібно перевірити, чи лекція містить просунуті техніки обходу

#### 5. sql-injection-basic.json
**Лекція:** **ВІДСУТНЯ**
**Завдання:** Обхід автентифікації через SQL ін'єкцію
**Статус:** ❌ **НЕМОЖЛИВО** - Лекція відсутня!

#### 6. sql-injection-union.json
**Лекція:** **ВІДСУТНЯ**
**Завдання:** UNION-based SQL ін'єкція
**Статус:** ❌ **НЕМОЖЛИВО** - Лекція відсутня!

#### 7. xss-reflected.json
**Лекція:** **ВІДСУТНЯ**
**Завдання:** Reflected XSS, викрадення cookies
**Статус:** ❌ **НЕМОЖЛИВО** - Лекція відсутня!

#### 8. xss-stored.json
**Лекція:** **ВІДСУТНЯ**
**Завдання:** Stored XSS
**Статус:** ❌ **НЕМОЖЛИВО** - Лекція відсутня!

---

## 📝 План дій

### 🔴 Критичні (НЕГАЙНО)

1. **Створити sql-injection-complete.md**
   - Базова SQL ін'єкція (authentication bypass)
   - UNION-based SQL ін'єкція
   - Blind SQL injection
   - Захист від SQL ін'єкцій

2. **Створити xss-complete.md**
   - Reflected XSS
   - Stored XSS
   - DOM-based XSS
   - Викрадення cookies
   - Обхід XSS фільтрів

### 🟡 Високий пріоритет

3. **Додати категоризацію лекцій**
   - Створити розділи за рівнем складності
   - Групувати по темах
   - Оновити views/lectures.ejs для відображення категорій

4. **Створити відсутні лабораторні**
   - jwt-bypass.json (JWT атаки)
   - nosql-bypass.json (NoSQL injection)
   - file-upload-bypass.json (File upload)

### 🟢 Середній пріоритет

5. **Додати лабораторні для решти лекцій**
   - API testing lab
   - GraphQL lab
   - Insecure deserialization lab
   - Information disclosure lab

6. **Перевірити складні лабораторні**
   - Переконатися, що csrf-token-bypass можна розв'язати тільки з лекції

### 🔵 Низький пріоритет

7. **Додаткові поліпшення**
   - HTTP Request Smuggling lab
   - HTTP Host Header lab
   - Clickjacking lab
   - LLM Prompt Injection lab

---

## 📊 Статистика

| Метрика | Значення |
|---------|----------|
| Всього лекцій | 14 |
| Лекції з лабораторними | 4 |
| Лекції БЕЗ лабораторних | 10 |
| Всього лабораторних | 8 |
| Лабораторні БЕЗ лекцій | 4 (SQL, XSS) |
| Відсоток покриття | 50% (4/8 лабораторних мають лекції) |

---

## ✅ Висновки

### Що працює добре:
1. ✅ Кожна лекція має окремий файл (Markdown → HTML)
2. ✅ Навігація з окремими розділами (Лекції, Лабораторні)
3. ✅ 4 з 8 лабораторних мають відповідні лекції
4. ✅ Наявні лекції є детальними та повними

### Що потребує виправлення:
1. ❌ Відсутні 2 критичні лекції (SQL Injection, XSS)
2. ❌ Немає категоризації лекцій за темами/складністю
3. ❌ 10 лекцій не мають практичних лабораторних
4. ❌ Потрібна додаткова структуризація контенту

### Рекомендації:
1. **НЕГАЙНО** створити лекції для SQL Injection та XSS
2. Додати категорії/розділи для кращої навігації
3. Поступово додавати лабораторні для решти тем
4. Переконатися, що всі лабораторні розв'язуються тільки технікамизі своїх лекцій

---

**Підготовлено:** AI Assistant
**Для:** Навчальна платформа університету
**Мова:** Українська 🇺🇦
