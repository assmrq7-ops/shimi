# 🚀 פקודות מהירות להעלאה ל-GitHub

## העלאה ראשונית (פעם אחת בלבד)

פשוט העתק והדבק את כל הפקודות האלה לטרמינל:

```bash
git init
git add .
git commit -m "🌾 Initial commit - Arbess Order Manager System"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/arbess-order-manager.git
git push -u origin main
```

⚠️ **חשוב:** שנה `YOUR-USERNAME` לשם המשתמש שלך ב-GitHub!

---

## עדכון קוד קיים (אחרי שינויים)

אחרי כל שינוי בקוד, הרץ:

```bash
git add .
git commit -m "תיאור השינוי שעשית"
git push
```

**דוגמאות לתיאורים טובים:**
- `git commit -m "תיקון באג בהחזרות"`
- `git commit -m "הוספת תכונה: סינון לקוחות"`
- `git commit -m "שיפור עיצוב בדף הבית"`

---

## שחזור שינויים

אם עשית טעות ורוצה לבטל:

```bash
# ביטול שינויים שלא נשמרו
git checkout .

# חזרה ל-commit קודם
git reset --hard HEAD~1
```

---

## בדיקת מצב

```bash
# מה השתנה?
git status

# מה עשיתי?
git log --oneline

# השוואה לגרסה הקודמת
git diff
```

---

## סנכרון עם GitHub

```bash
# הורדת שינויים מ-GitHub
git pull

# העלאת שינויים ל-GitHub
git push
```

---

## שגיאות נפוצות

### שגיאה: "remote origin already exists"
```bash
git remote remove origin
git remote add origin https://github.com/YOUR-USERNAME/arbess-order-manager.git
```

### שגיאה: "Updates were rejected"
```bash
git pull origin main --rebase
git push origin main
```

### שגיאה: "Permission denied"
צריך Personal Access Token - ראה GITHUB_UPLOAD_INSTRUCTIONS.md

---

## 💡 טיפים

1. **תעשה commit לעיתים קרובות** - כל שינוי קטן
2. **כתוב תיאורים ברורים** - תודה לעצמך בעתיד
3. **push לפני שאתה סוגר את המחשב** - כדי לגבות
4. **pull לפני שאתה מתחיל לעבוד** - כדי לקבל עדכונים

---

זהו! פשוט והיעיל 🎯