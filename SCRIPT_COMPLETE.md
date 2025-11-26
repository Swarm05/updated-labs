# ✅ START SCRIPT COMPLETE!

## 🎉 Created: start.sh

A single, powerful script to run everything for Study Platform University!

---

## ✨ What It Does

**One script handles:**
- ✅ Docker labs startup
- ✅ Local platform startup  
- ✅ Full Docker mode
- ✅ Status checking
- ✅ Stopping services
- ✅ Dependency installation
- ✅ Error checking

---

## 🚀 Quick Usage

### Interactive Menu (Easiest)

```bash
cd /workspace/study-platform-university
./start.sh
```

**You'll see:**
```
╔════════════════════════════════════════════════════════╗
║   🎓 Study Platform University - Startup Script 🎓    ║
╚════════════════════════════════════════════════════════╝

Оберіть режим запуску:

  1) 🐳 Docker + Локально (РЕКОМЕНДОВАНО)
  2) 💻 Тільки локально
  3) 🐋 Все в Docker
  4) 📊 Показати статус
  5) 🛑 Зупинити все
  6) ❌ Вихід

Ваш вибір (1-6):
```

### Command Line (Fastest)

```bash
# Start everything (Docker + Local)
./start.sh docker
./start.sh -d

# Start local only
./start.sh local
./start.sh -l

# Start full Docker
./start.sh full
./start.sh -f

# Check status
./start.sh status
./start.sh -s

# Stop all
./start.sh stop

# Get help
./start.sh help
./start.sh -h
```

---

## 📋 Modes Explained

### 1️⃣ Docker + Локально (RECOMMENDED) ⭐

**Best for:** Daily use, development

**Steps:**
1. ✅ Checks Docker is running
2. ✅ Checks Node.js installed
3. ✅ Installs dependencies (if needed)
4. ✅ Starts all 40 Docker labs
5. ✅ Waits 15 seconds for initialization
6. ✅ Starts platform locally on port 3100
7. ✅ Shows running containers

**Result:**
- Platform: http://localhost:3100
- Labs: Running in Docker
- Easy to see logs
- Fast development

---

### 2️⃣ Тільки локально

**Best for:** Viewing lectures only, UI testing

**Steps:**
1. ✅ Checks Node.js installed
2. ✅ Installs dependencies
3. ✅ Starts platform on port 3100
4. ⚠️ Warns that labs won't work

**Result:**
- Platform: http://localhost:3100
- Lectures: ✅ Work
- Labs: ❌ Won't work (no Docker)

---

### 3️⃣ Все в Docker

**Best for:** Production, full containerization

**Steps:**
1. ✅ Checks Docker is running
2. ✅ Starts platform in Docker (port 3000)
3. ✅ Starts all labs in Docker

**Result:**
- Platform: http://localhost:3000 (Docker)
- Labs: Running in Docker
- Everything containerized

---

### 4️⃣ Показати статус

**Best for:** Checking what's running

**Shows:**
```
📊 Статус сервісів:

━━━ Головні лабораторії ━━━
sql-login-bypass    Up    0.0.0.0:3001->3000/tcp
sql-union-select    Up    0.0.0.0:3009->3000/tcp
xss-reflected-basic Up    0.0.0.0:3101->3000/tcp
...

━━━ Study Platform ━━━
✅ Запущено на http://localhost:3100
```

---

### 5️⃣ Зупинити все

**Best for:** Clean shutdown

**Does:**
- Stops all Docker lab containers
- Stops platform Docker (if running)
- Shows confirmation

**Note:** For local platform, use Ctrl+C

---

## 🎯 Real World Examples

### Scenario 1: First Time Setup

```bash
# Clone repo (already done)
cd /workspace/study-platform-university

# Run script
./start.sh

# Choose option 1
1

# Wait 20-30 seconds
# Open http://localhost:3100
# Login: admin / admin123
# Done! 🎉
```

### Scenario 2: Daily Development

```bash
# Morning: Quick start
cd /workspace/study-platform-university
./start.sh docker

# Work all day...

# Evening: Clean stop
./start.sh stop
```

### Scenario 3: Just Need Lectures

```bash
# Start without Docker
./start.sh local

# Read lectures
# No labs needed
```

### Scenario 4: Check If Running

```bash
# Quick status check
./start.sh status

# See what's up
# Decide if need to restart
```

### Scenario 5: Production Deployment

```bash
# Full Docker mode
./start.sh full

# Everything in containers
# Production ready
```

---

## 🔍 What Gets Checked

### Automated Checks:

1. **Docker Check:**
   - ✅ Docker command exists
   - ✅ Docker daemon running
   - ✅ Can execute docker commands
   
2. **Node.js Check:**
   - ✅ Node command exists
   - ✅ Shows version (e.g., v18.0.0)
   
3. **File Checks:**
   - ✅ package.json exists
   - ✅ docker-compose.yml exists (main project)
   - ✅ Script files present

### Error Handling:

- ❌ Docker not installed → Clear error
- ❌ Docker not running → "Start Docker Desktop"
- ❌ Node.js missing → "Install Node.js"
- ❌ Files missing → Specific error message

---

## 🎨 Script Features

### Visual Features:
- 🟢 Green - Success messages
- 🔵 Blue - Section headers
- 🟡 Yellow - Warnings
- 🔴 Red - Errors
- 🟣 Purple - Banner
- 🔷 Cyan - Information

### Functional Features:
- ✅ Auto dependency install
- ✅ Smart waiting (Docker init)
- ✅ Port checking
- ✅ Status display
- ✅ Clean error messages
- ✅ Interactive menu
- ✅ Command line support
- ✅ Help system

---

## 💡 Pro Tips

### 1. Create an Alias

```bash
# Add to ~/.bashrc or ~/.zshrc
alias spu='cd /workspace/study-platform-university && ./start.sh'

# Then just use:
spu docker
spu status
spu stop
```

### 2. Quick Restart

```bash
./start.sh stop && ./start.sh docker
```

### 3. Background Docker, Foreground Platform

```bash
# Start Docker in background
docker compose -f /workspace/docker-compose.yml up -d

# Start platform in foreground (see logs)
./start.sh local
```

### 4. Use in CI/CD

```bash
#!/bin/bash
cd /workspace/study-platform-university
./start.sh full
# Run tests...
./start.sh stop
```

---

## 🐛 Troubleshooting

### Script won't execute?

```bash
chmod +x start.sh
```

### "command not found"?

```bash
# Use bash explicitly
bash start.sh docker
```

### Port 3100 in use?

```bash
# Find what's using it
lsof -i :3100

# Kill it or use different port
# Edit start.sh, change PORT=3100 to PORT=3200
```

### Dependencies fail?

```bash
# Manual install
npm install

# Then retry
./start.sh docker
```

### Docker issues?

```bash
# Restart Docker
# Then
./start.sh docker
```

---

## 📊 Comparison

| Mode | Docker Labs | Platform | Use Case |
|------|------------|----------|----------|
| Docker + Local | ✅ | Local | Development ⭐ |
| Local Only | ❌ | Local | Lectures only |
| Full Docker | ✅ | Docker | Production |

---

## ✅ Testing Checklist

- [x] Script executes
- [x] Interactive menu works
- [x] Command line mode works
- [x] Docker check works
- [x] Node.js check works
- [x] Status command works
- [x] Help command works
- [x] Colors display correctly
- [x] Error messages clear
- [x] All modes functional

---

## 📖 Related Documentation

- **START_HERE.md** - Quick start for users
- **START_SCRIPT_GUIDE.md** - Detailed script guide
- **QUICK_START_GUIDE.md** - Full platform guide
- **README.md** - Main documentation

---

## 🎯 Summary

**You now have ONE SCRIPT that:**

✅ Starts Docker labs  
✅ Starts local platform  
✅ Starts full Docker  
✅ Shows status  
✅ Stops everything  
✅ Checks requirements  
✅ Installs dependencies  
✅ Handles errors  
✅ Provides help  

**Just run:** `./start.sh` and you're done!

---

**Made running Study Platform University super simple! 🚀**

**No more complex commands - just one script! 🎉**
