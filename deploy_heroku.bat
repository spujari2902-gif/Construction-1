@echo off
REM Quick Deploy Script - Deploy to Heroku in minutes

setlocal enabledelayedexpansion
color 0B
cls

echo.
echo ============================================
echo   🚀 CONSTRUCTION APP - QUICK DEPLOY WIZARD
echo ============================================
echo.
echo This script will help you deploy to Heroku
echo in just a few clicks!
echo.
echo ============================================
echo.

REM Check if Git is installed
git --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    color 0C
    echo ✗ Git is not installed!
    echo.
    echo Download from: https://git-scm.com
    echo.
    pause
    exit /b 1
)

echo ✓ Git found
echo.

REM Check if Heroku CLI is installed
heroku --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    color 0C
    echo ✗ Heroku CLI is not installed!
    echo.
    echo Download from: https://devcenter.heroku.com/articles/heroku-cli
    echo.
    pause
    exit /b 1
)

echo ✓ Heroku CLI found
echo.

REM Check if Python is installed
python3.12 --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    color 0C
    echo ✗ Python 3.12 is not installed!
    echo.
    pause
    exit /b 1
)

echo ✓ Python 3.12 found
echo.

echo ============================================
echo   PREREQUISITE CHECK PASSED ✓
echo ============================================
echo.
echo Next Steps:
echo.
echo 1. Make sure you have a Heroku account
echo    Sign up: https://www.heroku.com
echo.
echo 2. Run this command when ready:
echo    heroku login
echo.
echo 3. Then continue with this script
echo.
pause

REM Initialize Git repository
echo.
echo ============================================
echo   INITIALIZING GIT
echo ============================================
echo.

if not exist ".git" (
    echo Setting up Git repository...
    git config --global user.email "your@email.com" 2>nul
    git config --global user.name "Your Name" 2>nul
    git init
    git add .
    git commit -m "Construction Project Management System v1.0 - Initial commit"
    echo ✓ Git repository initialized
) else (
    echo ✓ Git repository already exists
)

echo.

REM Check if logged into Heroku
heroku auth:whoami >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    color 0C
    echo ✗ Not logged into Heroku!
    echo.
    echo Run: heroku login
    echo.
    pause
    exit /b 1
)

echo ✓ Heroku login verified
echo.

REM Create Heroku app
echo ============================================
echo   CREATING HEROKU APP
echo ============================================
echo.
echo Choose an app name (or press Enter for random name):
echo.
set /p app_name="App name (lowercase, 5-30 chars): "

if "%app_name%"=="" (
    echo Creating app with random name...
    heroku create
) else (
    echo Creating app: %app_name%
    heroku create %app_name%
)

if %ERRORLEVEL% NEQ 0 (
    color 0C
    echo ✗ Failed to create Heroku app
    echo App name might be taken. Try another name.
    pause
    exit /b 1
)

echo ✓ Heroku app created
echo.

REM Deploy
echo ============================================
echo   DEPLOYING APPLICATION
echo ============================================
echo.
echo Pushing code to Heroku...
echo This may take 2-3 minutes...
echo.

git push heroku main

if %ERRORLEVEL% NEQ 0 (
    color 0C
    echo ✗ Deploy failed!
    echo Check error messages above
    pause
    exit /b 1
)

echo ✓ Application deployed
echo.

REM Initialize database
echo ============================================
echo   INITIALIZING DATABASE
echo ============================================
echo.
echo Setting up database with test data...

heroku run python3.12 init_db.py

if %ERRORLEVEL% NEQ 0 (
    color 0C
    echo ! Database init may have issues
    echo You can manually run: heroku run python3.12 init_db.py
)

echo ✓ Database initialized (or attempted)
echo.

REM Success
color 0A
cls
echo.
echo ✓✓✓ DEPLOYMENT SUCCESSFUL! ✓✓✓
echo.
echo ============================================
echo  🎉 YOUR APP IS NOW LIVE!
echo ============================================
echo.
echo Get your app URL:
heroku info -s | find "web_url" | (
    for /F "tokens=2 delims==" %%A in ('findstr /R "."') do echo   %%A
)
echo.
echo OR run: heroku open
echo.
echo ============================================
echo   LOGIN CREDENTIALS
echo ============================================
echo.
echo Username: store
echo Password: password123
echo.
echo ============================================
echo.
echo NEXT STEPS:
echo.
echo 1. Test your app:
echo    heroku open
echo.
echo 2. View logs:
echo    heroku logs --tail
echo.
echo 3. Invite team members
echo.
echo 4. Setup custom domain (optional):
echo    heroku domains:add yourdomain.com
echo.
echo 5. View dashboard:
echo    heroku dashboard
echo.
echo ============================================
echo.

pause
