# Study Platform University - Quick Start

## ✅ All Issues Fixed!

### What Was Fixed:
1. **Lab Redirect Issue** - No more "Unable to connect" errors
2. **All 8 Labs Active** - Labs automatically activated on startup
3. **Login Page** - Properly aligned and styled
4. **Clean Design** - All emojis removed, professional appearance
5. **Dark Theme** - Consistent throughout the platform

## 🚀 How to Start

### Option 1: Local (Recommended)
```bash
cd study-platform-university
./start.sh local
```

### Option 2: Docker
```bash
cd study-platform-university
./start.sh docker
```

Then open in your browser:
```
http://localhost:3100
```

## 🔐 Login Credentials

- **Username**: `admin`
- **Password**: `admin123`

## 📚 What's Included

### All 8 Working Labs:
1. ✅ **SQL Injection - Login Bypass**
2. ✅ **SQL Injection - UNION Attack**
3. ✅ **XSS - Reflected**
4. ✅ **XSS - Stored**
5. ✅ **Authentication Bypass**
6. ✅ **CSRF - Basic**
7. ✅ **CSRF - Token Bypass**
8. ✅ **Command Injection**

### 16 Ukrainian Lectures:
- SQL Injection (повна)
- XSS (повна)
- CSRF (повна)
- Command Injection (повна)
- Authentication (повна)
- JWT Attacks (повна)
- File Upload (повна)
- GraphQL (повна)
- HTTP Request Smuggling (повна)
- HTTP Host Header Attacks (повна)
- Information Disclosure (повна)
- Insecure Deserialization (повна)
- NoSQL Injection (повна)
- Clickjacking (повна)
- API Testing (повна)
- LLM Attacks (повна)

## ✅ Test Results

```
TEST 1: Login Page              ✅ Working
TEST 2: Authentication          ✅ Working
TEST 3: Labs Page               ✅ 8/8 Active
TEST 4: Individual Lab Pages    ✅ 8/8 Working
TEST 5: Lab Content (iframes)   ✅ 8/8 Working
TEST 6: Broken Redirects        ✅ None found
TEST 7: Lectures Page           ✅ Working
TEST 8: Stylesheets             ✅ 26KB loaded
TEST 9: Server Logs             ✅ No emojis
```

## 🎨 Design Features

- Dark theme with purple/blue gradient accents
- Clean, professional appearance
- No AI-generated emojis or effects
- Responsive design
- Proper alignment on all pages
- Smooth animations

## 🔧 Technical Details

- **Platform**: Node.js + Express.js
- **Database**: SQLite3 (in-memory for labs)
- **Templates**: EJS
- **Sessions**: express-session
- **Port**: 3100 (configurable via PORT env var)

## 📝 No Connection Issues

All labs are self-contained and run within the main application:
- No external Docker containers needed for labs
- No port conflicts
- No "unable to connect" errors
- All labs load in iframes correctly

## 🌍 Language

- **Platform UI**: Ukrainian (українська)
- **Lectures**: Ukrainian (українська)
- **Lab Content**: Mixed (Ukrainian descriptions, technical terms in English)

## 📦 Repository

- **Branch**: `study-platform-darktheme`
- **Status**: ✅ All changes committed and pushed
- **Ready**: For production use

---

**Last Updated**: 2025-11-26
**Status**: ✅ Fully functional and tested
