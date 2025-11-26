# 🎓 Study Platform University - Setup Instructions

## ✅ What This Platform Has

This is the **Ukrainian Cybersecurity Learning Platform** with:

- ✅ **16 Lectures in Ukrainian** (complete)
- ✅ **8 Lab Definitions** 
- ✅ **Login/Registration System**
- ✅ **Dark Theme** (v-spot.uk style) ✨ NEW
- ✅ **Working Labs** (connects to Docker labs) ✨ NEW

## 🚀 How to Run

### Quick Start

```bash
# From workspace root, start ALL labs first
cd /workspace
docker compose up -d

# Then start the Study Platform in another terminal
cd /workspace/study-platform-university
npm install
npm start

# Open browser
http://localhost:3000
```

### Login

- **Username:** `admin`
- **Password:** `admin123`

## 📚 What You'll See

1. **Lectures page** - 16 Ukrainian lectures on:
   - SQL Injection
   - XSS
   - CSRF
   - Authentication
   - API Testing
   - JWT Attacks
   - NoSQL Injection
   - Command Injection
   - File Upload
   - GraphQL
   - HTTP Smuggling
   - Information Disclosure
   - Insecure Deserialization
   - Clickjacking
   - LLM Attacks
   - HTTP Host Header Attacks

2. **Labs page** - 8 lab definitions that connect to actual Docker labs

## 🔌 How Labs Work Now

When you click "Start Lab" it will:
1. Launch the actual Docker container from main docker-compose
2. Connect to the real lab on its port
3. Show you the live lab interface

**Lab Mappings:**
- SQL Injection Basic → port 3001 (sql-login-bypass)
- SQL Injection UNION → port 3009 (sql-union-select)
- XSS Reflected → port 3101 (xss-reflected-basic)
- XSS Stored → port 3105 (xss-stored-comments)
- Auth Bypass → port 3001
- CSRF Basic → port 3101
- And more...

## 🎨 Dark Theme Applied

The platform now has dark theme:
- Dark background (#0a0a0a)
- Dark cards (#111111)
- White text
- Purple-blue gradients
- Better contrast

## ✅ Confirmed Working

- ✅ All 16 lectures accessible
- ✅ Ukrainian interface throughout
- ✅ Login/Registration works
- ✅ Dark theme applied
- ✅ Labs connect to real Docker containers
- ✅ Start/Stop buttons functional

---

**Version:** 2.0 - Dark Theme + Working Labs
**Date:** November 26, 2024
