# 04 — נוהל עבודה (Workflow SOP)

> נוהל קבוע לכל פרויקט לקוח. עקבו אחריו כדי לעבוד בבטחה ובאופן הפיך.

## מודל הענפים (Branches)
```
main         ⟷  Theme חי (Production)      ← נוגעים רק דרך merge מאושר
development  ⟷  Theme draft (Staging)      ← בודקים כאן
feature/*        עבודה על פיצ'ר בודד        ← לא מחובר, מקומי
```

## הקמת לקוח חדש (פעם אחת)
```bash
cp -r client-playbook clients/<client>
cd clients/<client>
# מלא .env לפי .env.example, ודא token עובד:
#   GET https://<store>/admin/api/2025-01/shop.json
shopify theme pull --theme <LIVE_ID> --path ./theme     # גיבוי בסיס
git init && git add . && git commit -m "Initial import"
gh repo create <client> --private --source=. --push      # אופציונלי
# ב-Shopify: Online Store > Themes > Import > Connect from GitHub
#   main -> live theme, development -> draft theme
```

## עבודה יומיומית על פיצ'ר
```bash
git checkout development && git pull
git checkout -b feature/<name>

shopify theme dev --store <store>     # תצוגה מקומית חיה (hot reload)
# ... עורכים, בודקים ב-http://127.0.0.1:9292 ...

git add . && git commit -m "<תיאור>"
```

## בדיקה ושחרור
```bash
# 1. מיזוג ל-staging ובדיקה ב-draft
git checkout development && git merge feature/<name> && git push
#    (GitHub מעדכן את ה-Theme draft — בדקו ב-Preview)

# 2. אישור לקוח -> שחרור לחי
git checkout main && git merge development && git push
#    (GitHub מעדכן את ה-Theme החי)
```
ללא GitHub:
```bash
shopify theme push --unpublished --theme "Staging"   # בדיקה
shopify theme push --theme <LIVE_ID> --allow-live    # שחרור
```

## כללי זהב 🛡️
1. **`git pull` לפני שמתחילים** (סנכרון דו-כיווני מול Theme Editor).
2. **גיבוי לפני שינוי גדול:** `theme pull` או Duplicate ב-Admin.
3. **לעולם לא לערוך ישירות על החי** — רק דרך merge מ-development.
4. **בודקים פעמיים:** מקומית (theme dev) ואז ב-draft, לפני main.
5. **תוכן ≠ קוד:** מוצרים/קולקציות דרך API; עיצוב/לוגיקה דרך Git.

## אבטחה
- `.env` לעולם לא ב-Git (ודאו `.gitignore`).
- Rotate לטוקנים בסיום פרויקט / חשד לדליפה.
- repo פרטי בלבד ללקוחות.

## מה לבקש מ-Claude Code
- "משוך את ה-Theme החי לגיבוי" / "צור feature branch ל-X"
- "הוסף section Y תואם-Horizon ובדוק מקומית"
- "צור 20 מוצרים מקובץ JSON דרך ה-API"
- תמיד: "דווח לפני שאתה נוגע ב-live".
