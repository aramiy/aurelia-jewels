# CLAUDE.md — מדריך עבודה ל-Claude Code (פרויקטי Shopify)

> קובץ זה נטען אוטומטית ע"י Claude Code. הוא מרכז את הכללים, הפקודות והמלכודות
> שנלמדו בשטח, כדי שכל פרויקט חנות יתנהל נכון מההתחלה.

## הקשר
אנחנו סוכנות קטנה שמנהלת חנויות Shopify ללקוחות מרובים. הידע שלנו ב-Shopify בינוני,
ולכן אנו נשענים על Claude Code לפיתוח, הוספת פיצ'רים והתאמות. **עבוד ביסודיות,
הסבר מה אתה עושה, ואל תניח ידע מתקדם מצידנו.**

## ⚠️ מלאכת מחשבת — מלכודות שכבר נתקלנו בהן (להימנע!)

1. **קידוד עברית (UTF-8):** PowerShell 5.1 קורא קבצים כ-ANSI אם אין BOM.
   - אל תטמיע טקסט עברי ישירות בסקריפט `.ps1`. שמור תוכן בקובץ `.json` נפרד
     וקרא עם `Get-Content -Encoding UTF8 -Raw`.
   - בשליחת body ל-Shopify API: `[System.Text.Encoding]::UTF8.GetBytes($json)`
     עם `-ContentType "application/json; charset=utf-8"`.

2. **סוגי טוקנים (לא לבלבל!):**
   - **Admin API access token** (`shpat_...`) → לגישת נתונים (מוצרים/עמודים/theme). זה מה שצריך.
   - **App automation token** / **Client Secret** (`shpss_`) → לא עובדים כ-X-Shopify-Access-Token.
   - בחנויות חדשות (Dev Dashboard): מפיקים `shpat_` עם **client_credentials grant**
     (ראה `03-PREREQUISITES.md`). הטוקן פג כל ~24h — מתחדש מה-Client ID+Secret.

3. **npm מוגדר offline במחשב הזה** (`.npmrc: offline=true`).
   - להתקנת חבילות: `npm install ... --offline=false --prefer-online`.

4. **פונטים:** לא כל פונט קיים בספריית Shopify (למשל Cormorant Garamond לא).
   - אם פונט לא תקף → טען מ-Google Fonts בסניפט מותאם ודרוס את משתני
     `--font-heading--family` / `--font-body--family` ב-CSS.

5. **Theme חי מול draft:** לעולם אל תערוך ישירות על החי.
   - דחיפה ל-theme חי דורשת `--allow-live`.
   - אם המשתמש "לא רואה שינוי" — כנראה הוא צופה ב-Theme הלא-נכון או ב-cache
     (הצע `Ctrl+Shift+R` / חלון פרטי).

6. **הרשאות חסרות:** עדכון תפריט ניווט דורש `write_online_store_navigation`.
   ודא שכל ה-scopes הדרושים קיימים *לפני* שמתחילים.

## פקודות נפוצות
```bash
shopify theme list                                   # אילו themes קיימים
shopify theme pull --theme <ID> --path .             # מושך theme
shopify theme dev --store <store>                    # תצוגה מקומית חיה
shopify theme push --unpublished --theme "<name>"    # דוחף ל-draft חדש
shopify theme push --theme <ID> --allow-live         # דוחף לחי (בזהירות!)
shopify theme publish --theme <ID>                   # מפרסם draft -> live
```

## כללי עבודה
- **דווח לפני כל שינוי משמעותי**, ובמיוחד לפני פעולה על ה-live.
- **גבה לפני שינוי:** `theme pull` או Duplicate ב-Admin.
- **Theme ≠ Data:** קוד ה-theme בקבצים/Git; מוצרים/קולקציות/עמודים דרך Admin API.
- **סודות:** לעולם אל תכתוב טוקנים בקוד שנכנס ל-Git. רק ב-`.env` (מוגן ב-`.gitignore`).
- **בדוק אחרי שינוי:** משוך את ה-URL בפועל או בקש מהמשתמש לאמת ב-Preview.

## מבנה פרויקט סטנדרטי
```
clients/<client>/
├── .env              # סודות (לא ב-git)
├── .env.example      # תבנית
├── CLAUDE.md         # הקובץ הזה
├── theme/            # קבצי ה-theme (assets/sections/templates/...)
└── scripts/          # סקריפטי API (יצירת מוצרים/קולקציות)
```
