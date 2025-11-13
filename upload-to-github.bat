@echo off
chcp 65001 >nul
color 0A

echo.
echo ===================================== 
echo    Arbess Order Manager - GitHub Upload
echo ===================================== 
echo.

REM בדיקה אם git מותקן
git --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Git לא מותקן במערכת!
    echo הורד Git מ-https://git-scm.com/downloads
    pause
    exit /b 1
)

REM קבלת שם משתמש
set /p github_username="מה שם המשתמש שלך ב-GitHub? "

if "%github_username%"=="" (
    echo ❌ חייב להזין שם משתמש!
    pause
    exit /b 1
)

REM קבלת שם repository
echo.
set /p repo_name="מה שם ה-repository? (ברירת מחדל: arbess-order-manager) "

if "%repo_name%"=="" (
    set repo_name=arbess-order-manager
)

echo.
echo ✅ נעלה ל: https://github.com/%github_username%/%repo_name%
echo.
pause

REM בדיקה אם יש כבר git
if exist ".git" (
    echo ⚠️  Git כבר קיים בתיקייה הזו
    set /p continue_choice="רוצה להמשיך? (y/n) "
    if not "%continue_choice%"=="y" (
        echo ביטול...
        pause
        exit /b 0
    )
) else (
    echo 🎬 מאתחל Git...
    git init
)

echo 📦 מוסיף קבצים...
git add .

echo 💾 יוצר commit...
git commit -m "🌾 Initial commit - Arbess Order Manager System"

echo 🌿 מגדיר branch ל-main...
git branch -M main

echo 🔗 מתחבר ל-GitHub...
git remote remove origin 2>nul
git remote add origin "https://github.com/%github_username%/%repo_name%.git"

echo 🚀 מעלה ל-GitHub...
git push -u origin main

if errorlevel 1 (
    echo.
    echo =====================================
    echo    ❌ שגיאה בהעלאה!
    echo =====================================
    echo.
    echo 💡 סיבות אפשריות:
    echo    1. ה-repository לא קיים ב-GitHub - צור אותו קודם!
    echo    2. אין הרשאות - צריך Personal Access Token
    echo    3. שם המשתמש או repository שגויים
    echo.
    echo 📖 קרא את GITHUB_UPLOAD_INSTRUCTIONS.md לפרטים נוספים
    echo.
) else (
    echo.
    echo =====================================
    echo    🎉 הצלחה! הפרויקט הועלה ל-GitHub!
    echo =====================================
    echo.
    echo 🌐 הקישור לפרויקט:
    echo    https://github.com/%github_username%/%repo_name%
    echo.
    echo 📚 השלבים הבאים:
    echo    1. היכנס לנטליפי: https://app.netlify.com
    echo    2. לחץ על 'Add new site' -^> 'Import from Git'
    echo    3. בחר את ה-repository הזה
    echo    4. Deploy! 🚀
    echo.
)

pause
