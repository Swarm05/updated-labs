# 📦 Детальна інструкція з установки

## Системні вимоги

### Мінімальні вимоги:
- **OS**: Linux, macOS, Windows 10/11
- **RAM**: 2 GB
- **Диск**: 500 MB вільного місця
- **Node.js**: >= 18.0.0 (для локальної установки)
- **Docker**: >= 20.10.0 (для Docker установки)

### Рекомендовані вимоги:
- **OS**: Ubuntu 20.04+ / macOS 12+ / Windows 11
- **RAM**: 4 GB
- **Диск**: 2 GB вільного місця
- **Node.js**: >= 20.0.0
- **Docker**: >= 24.0.0

## Установка через Docker (Рекомендовано)

### Крок 1: Встановлення Docker

#### Ubuntu/Debian:
```bash
# Оновлення системи
sudo apt update && sudo apt upgrade -y

# Встановлення Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# Додавання користувача до групи docker
sudo usermod -aG docker $USER
newgrp docker

# Перевірка установки
docker --version
```

#### macOS:
```bash
# Завантажте Docker Desktop з офіційного сайту
# https://www.docker.com/products/docker-desktop/

# Або через Homebrew
brew install --cask docker

# Запустіть Docker Desktop
open /Applications/Docker.app

# Перевірка
docker --version
```

#### Windows:
```powershell
# Завантажте Docker Desktop з офіційного сайту
# https://www.docker.com/products/docker-desktop/

# Після установки відкрийте PowerShell та перевірте
docker --version
```

### Крок 2: Встановлення Docker Compose

#### Linux:
```bash
# Docker Compose зазвичай йде разом з Docker Desktop
# Для окремої установки:
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Перевірка
docker-compose --version
```

#### macOS/Windows:
Docker Compose вже включений у Docker Desktop.

### Крок 3: Розгортання платформи

```bash
# 1. Перейдіть до директорії проекту
cd study-platform-university

# 2. Побудуйте та запустіть контейнери
docker-compose up --build -d

# 3. Перевірте статус
docker-compose ps

# 4. Перегляньте логи (якщо потрібно)
docker-compose logs -f

# 5. Відкрийте браузер
# http://localhost:3000
```

### Управління Docker контейнерами

```bash
# Зупинити платформу
docker-compose stop

# Запустити знову
docker-compose start

# Повністю видалити (з даними)
docker-compose down -v

# Перезапустити
docker-compose restart

# Переглянути логи конкретного сервісу
docker-compose logs study-platform
```

## Локальна установка (без Docker)

### Крок 1: Встановлення Node.js

#### Ubuntu/Debian:
```bash
# Використання NodeSource репозиторію
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt install -y nodejs

# Перевірка
node --version
npm --version
```

#### macOS:
```bash
# Через Homebrew
brew install node@20

# Або завантажте з офіційного сайту
# https://nodejs.org/

# Перевірка
node --version
npm --version
```

#### Windows:
```powershell
# Завантажте інсталятор з офіційного сайту
# https://nodejs.org/

# Після установки перевірте у PowerShell
node --version
npm --version
```

### Крок 2: Встановлення залежностей

```bash
# Перейдіть до директорії проекту
cd study-platform-university

# Встановіть пакети
npm install

# Якщо виникають помилки, спробуйте:
npm install --legacy-peer-deps
```

### Крок 3: Запуск платформи

```bash
# Режим продакшн
npm start

# Режим розробки (з автоперезавантаженням)
npm run dev

# Платформа доступна на:
# http://localhost:3000
```

## Налаштування для продакшн середовища

### 1. Створіть файл .env

```bash
cat > .env << 'EOF'
NODE_ENV=production
PORT=3000
SESSION_SECRET=your-super-secret-key-change-this
EOF
```

### 2. Налаштуйте HTTPS (опціонально)

```bash
# Створіть SSL сертифікати
openssl req -x509 -newkey rsa:4096 -keyout key.pem -out cert.pem -days 365 -nodes

# Оновіть server.js для використання HTTPS
```

### 3. Налаштуйте зворотний проксі (Nginx)

```nginx
# /etc/nginx/sites-available/study-platform

server {
    listen 80;
    server_name your-domain.com;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
```

```bash
# Активуйте конфігурацію
sudo ln -s /etc/nginx/sites-available/study-platform /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx
```

### 4. Налаштуйте systemd сервіс

```bash
# Створіть файл сервісу
sudo nano /etc/systemd/system/study-platform.service
```

```ini
[Unit]
Description=Study Platform University
After=network.target

[Service]
Type=simple
User=www-data
WorkingDirectory=/path/to/study-platform-university
ExecStart=/usr/bin/node server.js
Restart=on-failure
Environment=NODE_ENV=production
Environment=PORT=3000

[Install]
WantedBy=multi-user.target
```

```bash
# Активуйте сервіс
sudo systemctl daemon-reload
sudo systemctl enable study-platform
sudo systemctl start study-platform
sudo systemctl status study-platform
```

## Оновлення платформи

### Docker версія:
```bash
# 1. Зупиніть контейнери
docker-compose down

# 2. Оновіть код (git pull або розпакуйте нову версію)

# 3. Перебудуйте та запустіть
docker-compose up --build -d
```

### Локальна версія:
```bash
# 1. Зупиніть сервер (Ctrl+C)

# 2. Оновіть залежності
npm install

# 3. Запустіть знову
npm start
```

## Резервне копіювання

### Що потрібно зберігати:

1. **База даних користувачів** (якщо використовуєте реальну БД)
2. **Лекції** (`lectures/` директорія)
3. **Лабораторні** (`labs/definitions/` директорія)
4. **Конфігурація** (`.env` файл)

```bash
# Приклад скрипта резервного копіювання
#!/bin/bash
BACKUP_DIR="/backups/study-platform"
DATE=$(date +%Y%m%d_%H%M%S)

mkdir -p $BACKUP_DIR

# Копіювання важливих файлів
tar -czf $BACKUP_DIR/backup_$DATE.tar.gz \
    lectures/ \
    labs/definitions/ \
    .env \
    package.json

echo "Backup created: backup_$DATE.tar.gz"
```

## Вирішення проблем

### Проблема 1: "EADDRINUSE: address already in use"

```bash
# Знайдіть процес, що використовує порт
lsof -i :3000

# Або на Windows
netstat -ano | findstr :3000

# Зупиніть процес
kill -9 <PID>         # Linux/macOS
taskkill /PID <PID>   # Windows
```

### Проблема 2: "Cannot find module"

```bash
# Повністю видаліть node_modules та встановіть заново
rm -rf node_modules package-lock.json
npm install
```

### Проблема 3: Docker контейнер не запускається

```bash
# Перевірте логи
docker-compose logs

# Перевірте ресурси Docker
docker system df

# Очистіть невикористовувані ресурси
docker system prune -a
```

### Проблема 4: "Permission denied" (Linux)

```bash
# Надайте права на директорію
sudo chown -R $USER:$USER /path/to/study-platform-university

# Або запускайте з sudo (не рекомендується)
sudo npm start
```

## Тестування установки

```bash
# 1. Перевірте доступність головної сторінки
curl http://localhost:3000

# 2. Спробуйте увійти
curl -X POST http://localhost:3000/login \
  -d "username=admin&password=admin123" \
  -c cookies.txt

# 3. Перевірте доступ до лекцій
curl -b cookies.txt http://localhost:3000/lectures
```

## Підтримка та допомога

Якщо виникли проблеми:

1. Перевірте логи: `docker-compose logs` або консоль Node.js
2. Переконайтеся, що всі порти вільні
3. Перевірте системні вимоги
4. Створіть issue у репозиторії з детальним описом проблеми

---

**Успішної установки! 🚀**
