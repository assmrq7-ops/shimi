#!/bin/bash

# 🚀 סקריפט אוטומטי להעלאת Arbess Order Manager ל-GitHub

echo "🌾 ====================================="
echo "   Arbess Order Manager - GitHub Upload"
echo "===================================== 🌾"
echo ""

# בדיקה אם git מותקן
if ! command -v git &> /dev/null; then
    echo "❌ Git לא מותקן במערכת!"
    echo "הורד Git מ-https://git-scm.com/downloads"
    exit 1
fi

# שאלה: מה שם המשתמש ב-GitHub?
echo "📝 מה שם המשתמש שלך ב-GitHub?"
read -p "שם משתמש: " github_username

if [ -z "$github_username" ]; then
    echo "❌ חייב להזין שם משתמש!"
    exit 1
fi

# שאלה: מה שם ה-repository?
echo ""
echo "📝 מה שם ה-repository? (ברירת מחדל: arbess-order-manager)"
read -p "שם repository: " repo_name

if [ -z "$repo_name" ]; then
    repo_name="arbess-order-manager"
fi

echo ""
echo "✅ נעלה ל: https://github.com/$github_username/$repo_name"
echo ""

# בדיקה אם יש כבר git
if [ -d ".git" ]; then
    echo "⚠️  Git כבר קיים בתיקייה הזו"
    echo "רוצה להמשיך? (y/n)"
    read -p "בחירה: " continue_choice
    if [ "$continue_choice" != "y" ]; then
        echo "ביטול..."
        exit 0
    fi
else
    echo "🎬 מאתחל Git..."
    git init
fi

# הוספת כל הקבצים
echo "📦 מוסיף קבצים..."
git add .

# יצירת commit
echo "💾 יוצר commit..."
git commit -m "🌾 Initial commit - Arbess Order Manager System"

# הגדרת branch ל-main
echo "🌿 מגדיר branch ל-main..."
git branch -M main

# הסרת remote קיים אם יש
git remote remove origin 2>/dev/null

# הוספת remote חדש
echo "🔗 מתחבר ל-GitHub..."
git remote add origin "https://github.com/$github_username/$repo_name.git"

# העלאה
echo "🚀 מעלה ל-GitHub..."
if git push -u origin main; then
    echo ""
    echo "✅ ====================================="
    echo "   🎉 הצלחה! הפרויקט הועלה ל-GitHub!"
    echo "===================================== ✅"
    echo ""
    echo "🌐 הקישור לפרויקט:"
    echo "   https://github.com/$github_username/$repo_name"
    echo ""
    echo "📚 השלבים הבאים:"
    echo "   1. היכנס לנטליפי: https://app.netlify.com"
    echo "   2. לחץ על 'Add new site' → 'Import from Git'"
    echo "   3. בחר את ה-repository הזה"
    echo "   4. Deploy! 🚀"
    echo ""
else
    echo ""
    echo "❌ ====================================="
    echo "   שגיאה בהעלאה!"
    echo "===================================== ❌"
    echo ""
    echo "💡 סיבות אפשריות:"
    echo "   1. ה-repository לא קיים ב-GitHub - צור אותו קודם!"
    echo "   2. אין הרשאות - צריך Personal Access Token"
    echo "   3. שם המשתמש או repository שגויים"
    echo ""
    echo "📖 קרא את GITHUB_UPLOAD_INSTRUCTIONS.md לפרטים נוספים"
    echo ""
fi
