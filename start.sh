#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Banner
echo -e "${PURPLE}"
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║        🎓 Study Platform University - Startup Script 🎓       ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo -e "${NC}"

# Function to check if Docker is running
check_docker() {
    if ! command -v docker &> /dev/null; then
        echo -e "${RED}❌ Docker не встановлено${NC}"
        return 1
    fi
    
    if ! docker info &> /dev/null; then
        echo -e "${RED}❌ Docker не запущено. Запустіть Docker Desktop${NC}"
        return 1
    fi
    
    echo -e "${GREEN}✅ Docker готовий${NC}"
    return 0
}

# Function to check if Node.js is installed
check_node() {
    if ! command -v node &> /dev/null; then
        echo -e "${RED}❌ Node.js не встановлено${NC}"
        return 1
    fi
    
    NODE_VERSION=$(node -v)
    echo -e "${GREEN}✅ Node.js готовий (${NODE_VERSION})${NC}"
    return 0
}

# Function to install dependencies
install_deps() {
    echo -e "${CYAN}📦 Встановлення залежностей...${NC}"
    
    # Install main platform dependencies
    cd /workspace/study-platform-university
    if [ ! -d "node_modules" ]; then
        npm install
    else
        echo -e "${GREEN}✅ Залежності вже встановлені${NC}"
    fi
}

# Function to start Docker for study platform
start_docker_platform() {
    echo -e "${CYAN}🐳 Запуск Study Platform в Docker...${NC}"
    
    cd /workspace/study-platform-university
    
    # Check if docker-compose.yml exists
    if [ ! -f "docker-compose.yml" ]; then
        echo -e "${YELLOW}⚠️  Docker Compose не знайдено для платформи${NC}"
        echo -e "${CYAN}Продовжуємо в локальному режимі...${NC}"
        return 1
    fi
    
    # Clean up any conflicting containers
    echo -e "${YELLOW}🧹 Очищення старих контейнерів...${NC}"
    docker compose down 2>/dev/null
    
    # Start platform container
    echo -e "${YELLOW}⏳ Запуск платформи в Docker...${NC}"
    docker compose up -d
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ Study Platform запущено в Docker${NC}"
        return 0
    else
        echo -e "${RED}❌ Помилка запуску Docker${NC}"
        return 1
    fi
}

# Function to start local platform
start_local_platform() {
    echo -e "${CYAN}🚀 Запуск Study Platform локально...${NC}"
    
    cd /workspace/study-platform-university
    
    # Check if package.json exists
    if [ ! -f "package.json" ]; then
        echo -e "${RED}❌ package.json не знайдено${NC}"
        return 1
    fi
    
    # Set port
    PORT=${1:-3100}
    
    echo -e "${GREEN}🌐 Платформа буде доступна на http://localhost:${PORT}${NC}"
    echo -e "${YELLOW}🔑 Логін: admin / Пароль: admin123${NC}"
    echo -e "${CYAN}⏳ Запуск сервера...${NC}\n"
    
    # Start the server
    PORT=$PORT npm start
}

# Function to start with Docker
start_with_docker() {
    echo -e "\n${BLUE}═══════════════════════════════════════════════════════${NC}"
    echo -e "${BLUE}         Режим: Docker + Локальна платформа${NC}"
    echo -e "${BLUE}═══════════════════════════════════════════════════════${NC}\n"
    
    # Check Docker
    if ! check_docker; then
        echo -e "${RED}Неможливо запустити без Docker${NC}"
        exit 1
    fi
    
    # Check Node
    if ! check_node; then
        echo -e "${RED}Неможливо запустити без Node.js${NC}"
        exit 1
    fi
    
    # Install dependencies
    install_deps
    
    # Start local platform (no external Docker labs needed)
    echo -e "\n${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}  Запуск Study Platform...${NC}"
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"
    
    start_local_platform 3100
}

# Function to start local only (without Docker labs)
start_local_only() {
    echo -e "\n${BLUE}═══════════════════════════════════════════════════════${NC}"
    echo -e "${BLUE}         Режим: Тільки локальна платформа${NC}"
    echo -e "${BLUE}═══════════════════════════════════════════════════════${NC}\n"
    
    # Check Node
    if ! check_node; then
        echo -e "${RED}Неможливо запустити без Node.js${NC}"
        exit 1
    fi
    
    # Install dependencies
    install_deps
    
    echo -e "${YELLOW}⚠️  УВАГА: Лабораторії НЕ будуть працювати без Docker${NC}"
    echo -e "${YELLOW}    Ви зможете переглядати лекції та інтерфейс${NC}\n"
    
    # Start local platform
    start_local_platform 3100
}

# Function to start everything with Docker Compose
start_full_docker() {
    echo -e "\n${BLUE}═══════════════════════════════════════════════════════${NC}"
    echo -e "${BLUE}         Режим: Повний Docker (платформа + лаби)${NC}"
    echo -e "${BLUE}═══════════════════════════════════════════════════════${NC}\n"
    
    # Check Docker
    if ! check_docker; then
        echo -e "${RED}Неможливо запустити без Docker${NC}"
        exit 1
    fi
    
    cd /workspace/study-platform-university
    
    if [ -f "docker-compose.yml" ]; then
        echo -e "${CYAN}🐳 Запуск платформи через Docker...${NC}"
        docker compose up -d
        
        echo -e "\n${GREEN}✅ Платформа запущена в Docker${NC}"
        echo -e "${GREEN}🌐 Відкрийте: http://localhost:3000${NC}"
        echo -e "${YELLOW}🔑 Логін: admin / Пароль: admin123${NC}"
        
        # Also start main labs
        echo -e "\n${CYAN}🐳 Запуск головних лабораторій...${NC}"
        cd /workspace
        docker compose up -d
        
        echo -e "\n${GREEN}✅ Все запущено!${NC}"
        echo -e "${CYAN}📊 Переглянути статус:${NC} docker compose ps"
    else
        echo -e "${YELLOW}⚠️  Docker Compose для платформи не налаштовано${NC}"
        echo -e "${YELLOW}    Використовуйте режим 1 (Docker + Локально)${NC}"
        start_with_docker
    fi
}

# Function to stop everything
stop_all() {
    echo -e "\n${YELLOW}🛑 Зупинка всіх сервісів...${NC}"
    
    # Stop main labs
    cd /workspace
    if [ -f "docker-compose.yml" ]; then
        echo -e "${CYAN}Зупинка головних лабораторій...${NC}"
        docker compose down
    fi
    
    # Stop platform if in Docker
    cd /workspace/study-platform-university
    if [ -f "docker-compose.yml" ]; then
        echo -e "${CYAN}Зупинка платформи...${NC}"
        docker compose down
    fi
    
    echo -e "${GREEN}✅ Все зупинено${NC}"
}

# Function to show status
show_status() {
    echo -e "\n${CYAN}📊 Статус сервісів:${NC}\n"
    
    echo -e "${BLUE}━━━ Головні лабораторії ━━━${NC}"
    cd /workspace
    if docker compose ps 2>/dev/null | grep -q "Up"; then
        docker compose ps | grep "Up" | head -5
        TOTAL=$(docker compose ps | grep -c "Up")
        echo -e "${GREEN}... та ще $((TOTAL - 5)) контейнерів${NC}"
    else
        echo -e "${YELLOW}Не запущено${NC}"
    fi
    
    echo -e "\n${BLUE}━━━ Study Platform ━━━${NC}"
    if lsof -i :3100 &> /dev/null; then
        echo -e "${GREEN}✅ Запущено на http://localhost:3100${NC}"
    elif lsof -i :3000 &> /dev/null; then
        echo -e "${GREEN}✅ Запущено на http://localhost:3000${NC}"
    else
        echo -e "${YELLOW}⚪ Не запущено${NC}"
    fi
    
    echo ""
}

# Main menu
show_menu() {
    echo -e "${CYAN}"
    echo "Оберіть режим запуску:"
    echo ""
    echo "  1) 🐳 Docker + Локально (РЕКОМЕНДОВАНО)"
    echo "     └─ Запустить Docker лаби + платформу локально"
    echo ""
    echo "  2) 💻 Тільки локально"
    echo "     └─ Платформа без Docker (лаби не працюватимуть)"
    echo ""
    echo "  3) 🐋 Все в Docker"
    echo "     └─ Платформа + лаби в Docker"
    echo ""
    echo "  4) 📊 Показати статус"
    echo "     └─ Перевірити що запущено"
    echo ""
    echo "  5) 🛑 Зупинити все"
    echo "     └─ Зупинити всі Docker контейнери"
    echo ""
    echo "  6) ❌ Вихід"
    echo ""
    echo -e "${NC}"
}

# Parse command line arguments
if [ $# -eq 0 ]; then
    # Interactive mode
    while true; do
        show_menu
        read -p "Ваш вибір (1-6): " choice
        
        case $choice in
            1)
                start_with_docker
                break
                ;;
            2)
                start_local_only
                break
                ;;
            3)
                start_full_docker
                break
                ;;
            4)
                show_status
                ;;
            5)
                stop_all
                exit 0
                ;;
            6)
                echo -e "${GREEN}До побачення! 👋${NC}"
                exit 0
                ;;
            *)
                echo -e "${RED}❌ Невірний вибір. Оберіть 1-6${NC}"
                ;;
        esac
    done
else
    # Command line mode
    case $1 in
        docker|--docker|-d)
            start_with_docker
            ;;
        local|--local|-l)
            start_local_only
            ;;
        full|--full|-f)
            start_full_docker
            ;;
        status|--status|-s)
            show_status
            ;;
        stop|--stop)
            stop_all
            ;;
        help|--help|-h)
            echo "Використання: ./start.sh [режим]"
            echo ""
            echo "Режими:"
            echo "  docker, -d    Запустити Docker + локально"
            echo "  local, -l     Запустити тільки локально"
            echo "  full, -f      Запустити все в Docker"
            echo "  status, -s    Показати статус"
            echo "  stop          Зупинити все"
            echo "  help, -h      Показати цю довідку"
            echo ""
            echo "Без параметрів: інтерактивне меню"
            ;;
        *)
            echo -e "${RED}❌ Невідомий параметр: $1${NC}"
            echo "Використайте: ./start.sh --help"
            exit 1
            ;;
    esac
fi
