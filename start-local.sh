#!/bin/bash

# ============================================================================
# Навчальна платформа університету - Локальний запуск
# Study Platform for University - Local Start Script
# ============================================================================

set -e

# Кольори для виводу
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Функція для виведення заголовків
print_header() {
    echo ""
    echo -e "${BLUE}═══════════════════════════════════════════════════════════════════${NC}"
    echo -e "${BLUE}  $1${NC}"
    echo -e "${BLUE}═══════════════════════════════════════════════════════════════════${NC}"
    echo ""
}

# Функція для виведення успіху
print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

# Функція для виведення помилки
print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Функція для виведення попередження
print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

# Функція для виведення інформації
print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

# Перевірка, що скрипт запущено з правильної директорії
if [ ! -f "package.json" ] || [ ! -f "server.js" ]; then
    print_error "Скрипт повинен бути запущений з директорії study-platform-university/"
    print_info "Використовуйте: cd study-platform-university && ./start-local.sh"
    exit 1
fi

print_header "🎓 Навчальна платформа університету - Локальний запуск"

# Перевірка Node.js
print_info "Перевірка Node.js..."
if ! command -v node &> /dev/null; then
    print_error "Node.js не встановлено!"
    echo ""
    echo "Встановіть Node.js 18 або новішу версію:"
    echo ""
    echo "Ubuntu/Debian:"
    echo "  curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -"
    echo "  sudo apt install -y nodejs"
    echo ""
    echo "macOS:"
    echo "  brew install node@20"
    echo ""
    echo "Windows:"
    echo "  Завантажте з https://nodejs.org/"
    echo ""
    exit 1
fi

NODE_VERSION=$(node -v)
print_success "Node.js встановлено: $NODE_VERSION"

# Перевірка npm
print_info "Перевірка npm..."
if ! command -v npm &> /dev/null; then
    print_error "npm не встановлено!"
    exit 1
fi

NPM_VERSION=$(npm -v)
print_success "npm встановлено: $NPM_VERSION"

# Перевірка версії Node.js
NODE_MAJOR_VERSION=$(node -v | cut -d'.' -f1 | sed 's/v//')
if [ "$NODE_MAJOR_VERSION" -lt 18 ]; then
    print_warning "Рекомендується Node.js версії 18 або новіше"
    print_warning "Поточна версія: $NODE_VERSION"
    echo ""
    read -p "Продовжити? (y/n) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Перевірка node_modules
if [ ! -d "node_modules" ]; then
    print_header "📦 Встановлення залежностей"
    print_info "Виконується npm install..."
    npm install
    print_success "Залежності встановлено!"
else
    print_success "Залежності вже встановлено (node_modules існує)"
    echo ""
    read -p "Переустановити залежності? (y/n) " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        print_info "Виконується npm install..."
        npm install
        print_success "Залежності оновлено!"
    fi
fi

# Перевірка структури проекту
print_header "🔍 Перевірка структури проекту"

check_directory() {
    if [ -d "$1" ]; then
        print_success "$1/ існує"
    else
        print_error "$1/ відсутня!"
        return 1
    fi
}

check_file() {
    if [ -f "$1" ]; then
        print_success "$1 існує"
    else
        print_error "$1 відсутній!"
        return 1
    fi
}

STRUCTURE_OK=true

check_directory "lectures" || STRUCTURE_OK=false
check_directory "labs" || STRUCTURE_OK=false
check_directory "labs/definitions" || STRUCTURE_OK=false
check_directory "views" || STRUCTURE_OK=false
check_directory "public" || STRUCTURE_OK=false
check_directory "public/css" || STRUCTURE_OK=false

check_file "server.js" || STRUCTURE_OK=false
check_file "package.json" || STRUCTURE_OK=false

if [ "$STRUCTURE_OK" = false ]; then
    print_error "Структура проекту пошкоджена!"
    exit 1
fi

# Підрахунок файлів
LECTURES_COUNT=$(find lectures -name "*.md" 2>/dev/null | wc -l)
LABS_COUNT=$(find labs/definitions -name "*.json" 2>/dev/null | wc -l)

print_info "Знайдено лекцій: $LECTURES_COUNT"
print_info "Знайдено лабораторних: $LABS_COUNT"

# Перевірка портів
print_header "🔌 Перевірка портів"

check_port() {
    PORT=$1
    if lsof -Pi :$PORT -sTCP:LISTEN -t >/dev/null 2>&1 ; then
        print_warning "Порт $PORT вже використовується"
        echo ""
        echo "Процес, що використовує порт $PORT:"
        lsof -Pi :$PORT -sTCP:LISTEN
        echo ""
        read -p "Зупинити процес? (y/n) " -n 1 -r
        echo ""
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            PID=$(lsof -ti:$PORT)
            kill -9 $PID 2>/dev/null || sudo kill -9 $PID
            print_success "Процес зупинено"
        else
            print_error "Неможливо запустити сервер - порт зайнятий"
            exit 1
        fi
    else
        print_success "Порт $PORT вільний"
    fi
}

check_port 3000

# Створення директорії для активних лабораторних
if [ ! -d "labs/active" ]; then
    mkdir -p labs/active
    print_success "Створено директорію labs/active/"
fi

# Інформація про запуск
print_header "🚀 Запуск платформи"

print_info "Конфігурація:"
echo "  • Порт: 3000"
echo "  • URL: http://localhost:3000"
echo "  • Режим: розробка"
echo ""
print_info "Демо доступ:"
echo "  • Логін: admin"
echo "  • Пароль: admin123"
echo ""

# Запуск сервера
print_success "Запуск сервера..."
echo ""
echo -e "${GREEN}═══════════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  Платформа запущена!${NC}"
echo -e "${GREEN}  Відкрийте браузер: http://localhost:3000${NC}"
echo -e "${GREEN}  Натисніть Ctrl+C для зупинки${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════════════${NC}"
echo ""

# Запуск з логуванням
npm start
