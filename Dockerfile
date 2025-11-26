FROM node:18-alpine

# Встановлення додаткових інструментів та build tools для native modules (sqlite3)
RUN apk add --no-cache bash curl python3 make g++ sqlite-dev

WORKDIR /app

# Копіювання файлів залежностей
COPY package*.json ./

# Встановлення залежностей (including native modules)
RUN npm install --production

# Копіювання всього проекту
COPY . .

# Створення необхідних директорій
RUN mkdir -p labs/active

# Railway використовує динамічний PORT через змінну оточення
# EXPOSE не потрібен для Railway, але додаємо для сумісності
EXPOSE 3000

# Healthcheck для моніторингу (Railway compatible)
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
  CMD node -e "const port = process.env.PORT || 3000; require('http').get(`http://localhost:${port}`, (r) => {if (r.statusCode !== 200) throw new Error(r.statusCode)})"

# Запуск додатку
CMD ["npm", "start"]
