# 🚀 Start Script Guide

## Quick Start Script for Study Platform University

A single script to run everything - Docker labs + local platform!

---

## 📋 Usage

### Interactive Mode (Recommended)

```bash
cd /workspace/study-platform-university
./start.sh
```

**You'll see a menu:**
```
1) 🐳 Docker + Локально (РЕКОМЕНДОВАНО)
2) 💻 Тільки локально  
3) 🐋 Все в Docker
4) 📊 Показати статус
5) 🛑 Зупинити все
6) ❌ Вихід
```

### Command Line Mode

```bash
# Start Docker labs + local platform (recommended)
./start.sh docker
./start.sh -d

# Start only local platform (no labs)
./start.sh local
./start.sh -l

# Start everything in Docker
./start.sh full
./start.sh -f

# Show status
./start.sh status
./start.sh -s

# Stop everything
./start.sh stop

# Help
./start.sh help
./start.sh -h
```

---

## 🎯 Modes Explained

### 1. Docker + Локально (RECOMMENDED) ⭐

**What it does:**
1. Checks Docker is running
2. Checks Node.js is installed
3. Installs npm dependencies
4. Starts all Docker labs (40 containers)
5. Waits 15 seconds for initialization
6. Starts Study Platform locally on port 3100

**Result:**
- Labs running in Docker
- Platform running locally
- Best for development
- Easy to see logs

**Access:**
- Platform: `http://localhost:3100`
- Labs: ports 3001-3018, 3101-3123

---

### 2. Тільки локально

**What it does:**
1. Checks Node.js is installed
2. Installs npm dependencies
3. Starts Study Platform on port 3100
4. **WARNING:** Labs won't work without Docker!

**Use case:**
- Only want to view lectures
- Test UI changes
- No need for labs

**Access:**
- Platform: `http://localhost:3100`
- Labs: Won't work ❌

---

### 3. Все в Docker

**What it does:**
1. Checks Docker is running
2. Starts Study Platform in Docker (port 3000)
3. Starts all Docker labs

**Use case:**
- Production deployment
- Don't want Node.js locally
- Everything containerized

**Access:**
- Platform: `http://localhost:3000`
- Labs: ports 3001-3018, 3101-3123

---

### 4. Показати статус

**What it shows:**
- Running Docker containers
- Platform status (port 3100 or 3000)
- Quick overview

---

### 5. Зупинити все

**What it does:**
- Stops all Docker labs
- Stops platform Docker (if running)
- Cleans up

**Note:** Doesn't stop locally running platform (use Ctrl+C)

---

## 🎨 Features

### ✅ What the Script Does

- **Color output** - Easy to read
- **Error checking** - Validates Docker/Node.js
- **Auto-install** - Installs dependencies
- **Status display** - Shows running services
- **Smart waiting** - Waits for Docker to initialize
- **Interactive menu** - Easy to use
- **Command line** - For scripting

### 🛡️ Safety Features

- Checks if Docker is running
- Checks if Node.js is installed
- Validates files exist
- Shows clear error messages
- Won't break if services already running

---

## 📊 Examples

### Example 1: First Time Setup

```bash
cd /workspace/study-platform-university
./start.sh

# Choose: 1 (Docker + Локально)
# Script will:
# ✅ Check Docker
# ✅ Check Node.js
# ✅ Install dependencies
# ✅ Start Docker labs
# ✅ Wait 15 seconds
# ✅ Start platform
# ✅ Open http://localhost:3100
```

### Example 2: Quick Start (Already Setup)

```bash
./start.sh docker
# Everything starts automatically!
```

### Example 3: Check What's Running

```bash
./start.sh status

# Output:
# ━━━ Головні лабораторії ━━━
# sql-login-bypass    Up    0.0.0.0:3001->3000/tcp
# sql-union-select    Up    0.0.0.0:3009->3000/tcp
# ...
#
# ━━━ Study Platform ━━━
# ✅ Запущено на http://localhost:3100
```

### Example 4: Stop Everything

```bash
./start.sh stop

# Stops all Docker containers
# Clean shutdown
```

---

## 🔧 Troubleshooting

### Script won't run?

```bash
# Make it executable
chmod +x start.sh
```

### Docker not found?

```bash
# Install Docker Desktop
# Or start Docker daemon
```

### Port 3100 already in use?

Edit the script and change:
```bash
PORT=${1:-3100}
# to
PORT=${1:-3200}
```

### Dependencies fail to install?

```bash
# Manually install
cd /workspace/study-platform-university
npm install
```

---

## 📝 What Gets Checked

### Docker Check:
- ✅ Docker command exists
- ✅ Docker daemon is running
- ✅ Can execute docker commands

### Node.js Check:
- ✅ Node command exists
- ✅ Shows version

### Files Check:
- ✅ package.json exists
- ✅ docker-compose.yml exists (for main labs)

---

## 🎯 Recommended Workflow

### Daily Use:

```bash
# Morning: Start everything
./start.sh docker

# Work on platform...

# Evening: Stop everything
./start.sh stop
```

### Development:

```bash
# Start with auto-reload
./start.sh docker

# In another terminal, watch logs
docker compose logs -f

# Platform logs visible in main terminal
```

### Testing:

```bash
# Quick status check
./start.sh status

# Restart if needed
./start.sh stop
./start.sh docker
```

---

## 💡 Pro Tips

1. **Use command line mode for speed:**
   ```bash
   ./start.sh docker  # Faster than menu
   ```

2. **Check status before starting:**
   ```bash
   ./start.sh status
   ./start.sh docker
   ```

3. **Create an alias:**
   ```bash
   # Add to ~/.bashrc or ~/.zshrc
   alias spu='cd /workspace/study-platform-university && ./start.sh'
   
   # Then just use:
   spu docker
   ```

4. **Use in scripts:**
   ```bash
   #!/bin/bash
   cd /workspace/study-platform-university
   ./start.sh docker
   # Your other commands...
   ```

---

## 📋 Script Output Colors

- 🟢 **Green** - Success messages
- 🔵 **Blue** - Section headers
- 🟡 **Yellow** - Warnings
- 🔴 **Red** - Errors
- 🟣 **Purple** - Banner
- 🔷 **Cyan** - Info messages

---

## ✅ Summary

**One script does it all:**
- ✅ Checks requirements
- ✅ Installs dependencies
- ✅ Starts Docker labs
- ✅ Starts platform
- ✅ Shows status
- ✅ Stops everything

**Just run:** `./start.sh` and choose your mode!

---

**Made running the platform super easy! 🎉**
