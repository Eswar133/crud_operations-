@echo off
REM Setup Verification Script for Windows
REM This script verifies that all project components are properly set up

setlocal enabledelayedexpansion

echo.
echo ========================================
echo CRUD API - Setup Verification Script
echo ========================================
echo.

set checks_passed=0
set checks_failed=0

REM Check for Node.js
where node >nul 2>nul
if !errorlevel! equ 0 (
    for /f "tokens=*" %%i in ('node -v') do set NODE_VERSION=%%i
    echo [OK] Node.js installed: !NODE_VERSION!
    set /a checks_passed+=1
) else (
    echo [FAIL] Node.js not found (required)
    set /a checks_failed+=1
)

REM Check for npm
where npm >nul 2>nul
if !errorlevel! equ 0 (
    for /f "tokens=*" %%i in ('npm -v') do set NPM_VERSION=%%i
    echo [OK] npm installed: !NPM_VERSION!
    set /a checks_passed+=1
) else (
    echo [FAIL] npm not found (required)
    set /a checks_failed+=1
)

REM Check for Git
where git >nul 2>nul
if !errorlevel! equ 0 (
    echo [OK] Git installed
    set /a checks_passed+=1
) else (
    echo [FAIL] Git not found
    set /a checks_failed+=1
)

echo.
echo Backend Structure Check
echo =======================
echo.

if exist "backend" (
    echo [OK] backend directory exists
    set /a checks_passed+=1
) else (
    echo [FAIL] backend directory missing
    set /a checks_failed+=1
)

if exist "backend\src" (
    echo [OK] backend\src directory exists
    set /a checks_passed+=1
) else (
    echo [FAIL] backend\src directory missing
    set /a checks_failed+=1
)

if exist "backend\src\models" (
    echo [OK] backend\src\models directory exists
    set /a checks_passed+=1
) else (
    echo [FAIL] backend\src\models directory missing
    set /a checks_failed+=1
)

if exist "backend\src\controllers" (
    echo [OK] backend\src\controllers directory exists
    set /a checks_passed+=1
) else (
    echo [FAIL] backend\src\controllers directory missing
    set /a checks_failed+=1
)

if exist "backend\src\routes" (
    echo [OK] backend\src\routes directory exists
    set /a checks_passed+=1
) else (
    echo [FAIL] backend\src\routes directory missing
    set /a checks_failed+=1
)

if exist "backend\src\middleware" (
    echo [OK] backend\src\middleware directory exists
    set /a checks_passed+=1
) else (
    echo [FAIL] backend\src\middleware directory missing
    set /a checks_failed+=1
)

if exist "backend\src\config" (
    echo [OK] backend\src\config directory exists
    set /a checks_passed+=1
) else (
    echo [FAIL] backend\src\config directory missing
    set /a checks_failed+=1
)

echo.
echo Backend Files Check
echo ===================
echo.

if exist "backend\package.json" (
    echo [OK] backend\package.json exists
    set /a checks_passed+=1
) else (
    echo [FAIL] backend\package.json missing
    set /a checks_failed+=1
)

if exist "backend\.env.example" (
    echo [OK] backend\.env.example exists
    set /a checks_passed+=1
) else (
    echo [FAIL] backend\.env.example missing
    set /a checks_failed+=1
)

if exist "backend\Dockerfile" (
    echo [OK] backend\Dockerfile exists
    set /a checks_passed+=1
) else (
    echo [FAIL] backend\Dockerfile missing
    set /a checks_failed+=1
)

if exist "backend\src\index.js" (
    echo [OK] backend\src\index.js exists
    set /a checks_passed+=1
) else (
    echo [FAIL] backend\src\index.js missing
    set /a checks_failed+=1
)

echo.
echo Frontend Structure Check
echo ========================
echo.

if exist "frontend" (
    echo [OK] frontend directory exists
    set /a checks_passed+=1
) else (
    echo [FAIL] frontend directory missing
    set /a checks_failed+=1
)

if exist "frontend\src" (
    echo [OK] frontend\src directory exists
    set /a checks_passed+=1
) else (
    echo [FAIL] frontend\src directory missing
    set /a checks_failed+=1
)

if exist "frontend\src\components" (
    echo [OK] frontend\src\components directory exists
    set /a checks_passed+=1
) else (
    echo [FAIL] frontend\src\components directory missing
    set /a checks_failed+=1
)

if exist "frontend\src\pages" (
    echo [OK] frontend\src\pages directory exists
    set /a checks_passed+=1
) else (
    echo [FAIL] frontend\src\pages directory missing
    set /a checks_failed+=1
)

if exist "frontend\src\services" (
    echo [OK] frontend\src\services directory exists
    set /a checks_passed+=1
) else (
    echo [FAIL] frontend\src\services directory missing
    set /a checks_failed+=1
)

echo.
echo Frontend Files Check
echo ====================
echo.

if exist "frontend\package.json" (
    echo [OK] frontend\package.json exists
    set /a checks_passed+=1
) else (
    echo [FAIL] frontend\package.json missing
    set /a checks_failed+=1
)

if exist "frontend\Dockerfile" (
    echo [OK] frontend\Dockerfile exists
    set /a checks_passed+=1
) else (
    echo [FAIL] frontend\Dockerfile missing
    set /a checks_failed+=1
)

if exist "frontend\src\App.js" (
    echo [OK] frontend\src\App.js exists
    set /a checks_passed+=1
) else (
    echo [FAIL] frontend\src\App.js missing
    set /a checks_failed+=1
)

echo.
echo Documentation Check
echo ===================
echo.

if exist "README.md" (
    echo [OK] README.md exists
    set /a checks_passed+=1
) else (
    echo [FAIL] README.md missing
    set /a checks_failed+=1
)

if exist "QUICK_START.md" (
    echo [OK] QUICK_START.md exists
    set /a checks_passed+=1
) else (
    echo [FAIL] QUICK_START.md missing
    set /a checks_failed+=1
)

if exist "DEPLOYMENT_GUIDE.md" (
    echo [OK] DEPLOYMENT_GUIDE.md exists
    set /a checks_passed+=1
) else (
    echo [FAIL] DEPLOYMENT_GUIDE.md missing
    set /a checks_failed+=1
)

if exist "docker-compose.yml" (
    echo [OK] docker-compose.yml exists
    set /a checks_passed+=1
) else (
    echo [FAIL] docker-compose.yml missing
    set /a checks_failed+=1
)

echo.
echo ========================================
echo Verification Summary
echo ========================================
echo Passed: !checks_passed!
echo Failed: !checks_failed!
echo.

if !checks_failed! equ 0 (
    echo All checks passed!
    echo.
    echo Next steps:
    echo 1. Read QUICK_START.md
    echo 2. Install backend: cd backend ^&^& npm install
    echo 3. Install frontend: cd frontend ^&^& npm install
    echo 4. Set up .env files
    echo 5. Start MongoDB
    echo 6. Run: npm run dev (backend) and npm start (frontend)
    echo.
    exit /b 0
) else (
    echo Some checks failed. Please review the output.
    exit /b 1
)
