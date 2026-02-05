#!/bin/bash
# Setup Verification Script
# This script verifies that all project components are properly set up

echo "🔍 CRUD API - Setup Verification Script"
echo "========================================"
echo ""

# Color codes
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Counters
checks_passed=0
checks_failed=0

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to print check result
check_result() {
    if [ $1 -eq 0 ]; then
        echo -e "${GREEN}✅ PASS${NC}: $2"
        ((checks_passed++))
    else
        echo -e "${RED}❌ FAIL${NC}: $2"
        ((checks_failed++))
    fi
}

# Function to check file exists
check_file() {
    if [ -f "$1" ]; then
        check_result 0 "File exists: $1"
    else
        check_result 1 "File missing: $1"
    fi
}

# Function to check directory exists
check_dir() {
    if [ -d "$1" ]; then
        check_result 0 "Directory exists: $1"
    else
        check_result 1 "Directory missing: $1"
    fi
}

echo "📋 PREREQUISITES CHECK"
echo "====================="
echo ""

# Check Node.js
if command_exists node; then
    NODE_VERSION=$(node -v)
    check_result 0 "Node.js installed: $NODE_VERSION"
else
    check_result 1 "Node.js not found (required)"
fi

# Check npm
if command_exists npm; then
    NPM_VERSION=$(npm -v)
    check_result 0 "npm installed: $NPM_VERSION"
else
    check_result 1 "npm not found (required)"
fi

# Check Git
if command_exists git; then
    check_result 0 "Git installed"
else
    check_result 1 "Git not found"
fi

echo ""
echo "📂 BACKEND STRUCTURE CHECK"
echo "=========================="
echo ""

# Backend directories
check_dir "backend"
check_dir "backend/src"
check_dir "backend/src/models"
check_dir "backend/src/controllers"
check_dir "backend/src/routes"
check_dir "backend/src/middleware"
check_dir "backend/src/config"

echo ""
echo "📄 BACKEND FILES CHECK"
echo "====================="
echo ""

# Backend files
check_file "backend/package.json"
check_file "backend/.env.example"
check_file "backend/.gitignore"
check_file "backend/Dockerfile"
check_file "backend/src/index.js"
check_file "backend/src/models/User.js"
check_file "backend/src/models/Task.js"
check_file "backend/src/controllers/authController.js"
check_file "backend/src/controllers/taskController.js"
check_file "backend/src/routes/authRoutes.js"
check_file "backend/src/routes/taskRoutes.js"
check_file "backend/src/middleware/auth.js"
check_file "backend/src/middleware/errorHandler.js"
check_file "backend/src/config/database.js"
check_file "backend/src/config/swagger.js"

echo ""
echo "📂 FRONTEND STRUCTURE CHECK"
echo "==========================="
echo ""

# Frontend directories
check_dir "frontend"
check_dir "frontend/src"
check_dir "frontend/src/components"
check_dir "frontend/src/pages"
check_dir "frontend/src/services"
check_dir "frontend/src/styles"
check_dir "frontend/public"

echo ""
echo "📄 FRONTEND FILES CHECK"
echo "======================="
echo ""

# Frontend files
check_file "frontend/package.json"
check_file "frontend/.env.example"
check_file "frontend/.gitignore"
check_file "frontend/Dockerfile"
check_file "frontend/src/App.js"
check_file "frontend/src/index.js"
check_file "frontend/src/components/Alert.js"
check_file "frontend/src/components/Navbar.js"
check_file "frontend/src/components/TaskForm.js"
check_file "frontend/src/components/TaskList.js"
check_file "frontend/src/pages/LoginPage.js"
check_file "frontend/src/pages/RegisterPage.js"
check_file "frontend/src/pages/DashboardPage.js"
check_file "frontend/src/services/api.js"
check_file "frontend/src/services/authService.js"
check_file "frontend/src/styles/App.css"
check_file "frontend/public/index.html"

echo ""
echo "📚 DOCUMENTATION CHECK"
echo "======================"
echo ""

# Documentation files
check_file "README.md"
check_file "QUICK_START.md"
check_file "DEPLOYMENT_GUIDE.md"
check_file "ENVIRONMENT_SETUP.md"
check_file "PROJECT_SUMMARY.md"
check_file "INDEX.md"
check_file "ARCHITECTURE.md"
check_file "COMPLETION_SUMMARY.md"
check_file "POSTMAN_COLLECTION.json"

echo ""
echo "🐳 DOCKER FILES CHECK"
echo "===================="
echo ""

# Docker files
check_file "docker-compose.yml"
check_file "backend/Dockerfile"
check_file "frontend/Dockerfile"

echo ""
echo "⚙️ CONFIGURATION FILES CHECK"
echo "============================"
echo ""

# Config files
check_file ".gitignore"
check_file "backend/.env.example"
check_file "frontend/.env.example"

echo ""
echo "================================"
echo "📊 VERIFICATION SUMMARY"
echo "================================"
echo -e "${GREEN}✅ Passed: $checks_passed${NC}"
echo -e "${RED}❌ Failed: $checks_failed${NC}"
echo ""

if [ $checks_failed -eq 0 ]; then
    echo -e "${GREEN}🎉 ALL CHECKS PASSED!${NC}"
    echo ""
    echo "Next steps:"
    echo "1. Read QUICK_START.md"
    echo "2. Install backend: cd backend && npm install"
    echo "3. Install frontend: cd frontend && npm install"
    echo "4. Set up .env files (copy from .env.example)"
    echo "5. Start MongoDB"
    echo "6. Run: npm run dev (backend) & npm start (frontend)"
    echo ""
    exit 0
else
    echo -e "${YELLOW}⚠️ SOME CHECKS FAILED${NC}"
    echo "Please review the failed checks and ensure all files are present."
    echo ""
    exit 1
fi
