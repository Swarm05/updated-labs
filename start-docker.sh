#!/bin/bash

# ============================================================================
# Навчальна платформа університету - Docker запуск
# Study Platform for University - Docker Start Script
# ============================================================================

set -e

# Кольори для виводу
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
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
    echo -e "${CYAN}ℹ️  $1${NC}"
}

# Перевірка, що скрипт запущено з правильної директорії
if [ ! -f "docker-compose.yml" ] || [ ! -f "Dockerfile" ]; then
    print_error "Скрипт повинен бути запущений з директорії study-platform-university/"
    print_info "Використовуйте: cd study-platform-university && ./start-docker.sh"
    exit 1
fi

print_header "🐳 Навчальна платформа університету - Docker запуск"

# Перевірка Docker
print_info "Перевірка Docker..."
if ! command -v docker &> /dev/null; then
    print_error "Docker не встановлено!"
    echo ""
    echo "Встановіть Docker:"
    echo ""
    echo "Ubuntu/Debian:"
    echo "  curl -fsSL https://get.docker.com -o get-docker.sh"
    echo "  sudo sh get-docker.sh"
    echo "  sudo usermod -aG docker \$USER"
    echo "  newgrp docker"
    echo ""
    echo "macOS/Windows:"
    echo "  Завантажте Docker Desktop з https://www.docker.com/products/docker-desktop/"
    echo ""
    exit 1
fi

DOCKER_VERSION=$(docker --version)
print_success "Docker встановлено: $DOCKER_VERSION"

# Перевірка Docker Compose
print_info "Перевірка Docker Compose..."
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    print_error "Docker Compose не встановлено!"
    echo ""
    echo "Встановіть Docker Compose:"
    echo ""
    echo "Linux:"
    echo "  sudo curl -L \"https://github.com/docker/compose/releases/latest/download/docker-compose-\$(uname -s)-\$(uname -m)\" -o /usr/local/bin/docker-compose"
    echo "  sudo chmod +x /usr/local/bin/docker-compose"
    echo ""
    echo "macOS/Windows:"
    echo "  Docker Compose включений у Docker Desktop"
    echo ""
    exit 1
fi

if command -v docker-compose &> /dev/null; then
    COMPOSE_CMD="docker-compose"
    COMPOSE_VERSION=$(docker-compose --version)
else
    COMPOSE_CMD="docker compose"
    COMPOSE_VERSION=$(docker compose version)
fi

print_success "Docker Compose встановлено: $COMPOSE_VERSION"

# Перевірка, чи Docker daemon запущений
print_info "Перевірка Docker daemon..."
if ! docker info &> /dev/null; then
    print_error "Docker daemon не запущений!"
    echo ""
    echo "Запустіть Docker:"
    echo ""
    echo "Linux (systemd):"
    echo "  sudo systemctl start docker"
    echo ""
    echo "macOS/Windows:"
    echo "  Запустіть Docker Desktop"
    echo ""
    exit 1
fi

print_success "Docker daemon працює"

# Перевірка структури проекту
print_header "🔍 Перевірка структури проекту"

check_file() {
    if [ -f "$1" ]; then
        print_success "$1 існує"
    else
        print_error "$1 відсутній!"
        return 1
    fi
}

check_directory() {
    if [ -d "$1" ]; then
        print_success "$1/ існує"
    else
        print_error "$1/ відсутня!"
        return 1
    fi
}

STRUCTURE_OK=true

check_file "Dockerfile" || STRUCTURE_OK=false
check_file "docker-compose.yml" || STRUCTURE_OK=false
check_file "package.json" || STRUCTURE_OK=false
check_file "server.js" || STRUCTURE_OK=false

check_directory "lectures" || STRUCTURE_OK=false
check_directory "labs" || STRUCTURE_OK=false
check_directory "views" || STRUCTURE_OK=false
check_directory "public" || STRUCTURE_OK=false

if [ "$STRUCTURE_OK" = false ]; then
    print_error "Структура проекту пошкоджена!"
    exit 1
fi

# Підрахунок файлів
LECTURES_COUNT=$(find lectures -name "*.md" 2>/dev/null | wc -l)
LABS_COUNT=$(find labs/definitions -name "*.json" 2>/dev/null | wc -l)

print_info "Знайдено лекцій: $LECTURES_COUNT"
print_info "Знайдено лабораторних: $LABS_COUNT"

# Меню вибору дії
print_header "📋 Виберіть дію"
echo "1) Запустити платформу (docker-compose up)"
echo "2) Запустити у фоновому режимі (docker-compose up -d)"
echo "3) Перебудувати та запустити (docker-compose up --build)"
echo "4) Зупинити платформу (docker-compose down)"
echo "5) Переглянути логи (docker-compose logs)"
echo "6) Переглянути статус (docker-compose ps)"
echo "7) Повністю видалити (docker-compose down -v)"
echo "8) Вийти"
echo ""
read -p "Ваш вибір (1-8): " choice

case $choice in
    1)
        print_header "🚀 Запуск платформи"
        print_info "Запуск у інтерактивному режимі..."
        echo ""
        print_warning "Натисніть Ctrl+C для зупинки"
        echo ""
        sleep 2
        
        print_success "Виконується: $COMPOSE_CMD up"
        echo ""
        echo -e "${GREEN}═══════════════════════════════════════════════════════════════════${NC}"
        echo -e "${GREEN}  Після запуску відкрийте: http://localhost:3000${NC}"
        echo -e "${GREEN}  Логін: admin | Пароль: admin123${NC}"
        echo -e "${GREEN}═══════════════════════════════════════════════════════════════════${NC}"
        echo ""
        
        $COMPOSE_CMD up
        ;;
        
    2)
        print_header "🚀 Запуск у фоновому режимі"
        print_info "Запуск контейнерів..."
        
        $COMPOSE_CMD up -d
        
        echo ""
        print_success "Платформа запущена у фоновому режимі!"
        echo ""
        echo -e "${GREEN}═══════════════════════════════════════════════════════════════════${NC}"
        echo -e "${GREEN}  ✅ Платформа доступна на: http://localhost:3000${NC}"
        echo -e "${GREEN}  👤 Логін: admin | Пароль: admin123${NC}"
        echo ""
        echo -e "${CYAN}  Корисні команди:${NC}"
        echo -e "${CYAN}    Переглянути логи:  $COMPOSE_CMD logs -f${NC}"
        echo -e "${CYAN}    Зупинити:          $COMPOSE_CMD stop${NC}"
        echo -e "${CYAN}    Видалити:          $COMPOSE_CMD down${NC}"
        echo -e "${GREEN}═══════════════════════════════════════════════════════════════════${NC}"
        echo ""
        
        # Показати статус контейнерів
        sleep 2
        print_info "Статус контейнерів:"
        $COMPOSE_CMD ps
        ;;
        
    3)
        print_header "🔨 Перебудова та запуск"
        print_warning "Це може зайняти кілька хвилин..."
        
        print_info "Зупинка існуючих контейнерів..."
        $COMPOSE_CMD down
        
        print_info "Побудова Docker образу..."
        $COMPOSE_CMD build --no-cache
        
        print_info "Запуск контейнерів..."
        $COMPOSE_CMD up -d
        
        echo ""
        print_success "Платформа перебудована та запущена!"
        echo ""
        echo -e "${GREEN}═══════════════════════════════════════════════════════════════════${NC}"
        echo -e "${GREEN}  ✅ Платформа доступна на: http://localhost:3000${NC}"
        echo -e "${GREEN}  👤 Логін: admin | Пароль: admin123${NC}"
        echo -e "${GREEN}═══════════════════════════════════════════════════════════════════${NC}"
        echo ""
        
        sleep 2
        print_info "Статус контейнерів:"
        $COMPOSE_CMD ps
        ;;
        
    4)
        print_header "⏹️  Зупинка платформи"
        print_info "Зупинка та видалення контейнерів..."
        
        $COMPOSE_CMD down
        
        print_success "Платформа зупинена!"
        ;;
        
    5)
        print_header "📋 Перегляд логів"
        print_info "Показ останніх 100 рядків логів..."
        echo ""
        print_warning "Натисніть Ctrl+C для виходу"
        echo ""
        sleep 2
        
        $COMPOSE_CMD logs --tail=100 -f
        ;;
        
    6)
        print_header "📊 Статус контейнерів"
        
        $COMPOSE_CMD ps
        
        echo ""
        print_info "Детальна інформація:"
        docker ps --filter "name=study-platform" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
        ;;
        
    7)
        print_header "🗑️  Повне видалення"
        print_warning "Це видалить контейнери, мережі та volumes!"
        echo ""
        read -p "Ви впевнені? (yes/no): " confirm
        
        if [ "$confirm" = "yes" ]; then
            print_info "Видалення..."
            $COMPOSE_CMD down -v
            
            # Видалення образів
            print_info "Видалення Docker образів..."
            docker rmi study-platform-university-study-platform 2>/dev/null || true
            
            print_success "Платформа повністю видалена!"
        else
            print_info "Видалення скасовано"
        fi
        ;;
        
    8)
        print_info "Вихід"
        exit 0
        ;;
        
    *)
        print_error "Невірний вибір!"
        exit 1
        ;;
esac

echo ""
print_success "Готово!"
echo ""
