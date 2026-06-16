# 03 — דרישות מקדימות להתחלת פיתוח אוטומטי

> מה צריך להשיג/להתקין **לפני** ש-Claude יכול לעבוד מול החנות.

## א. כלים על המחשב (פעם אחת)
- [ ] **Node.js** (LTS) — `node --version`
- [ ] **Git** — `git --version`
- [ ] **Shopify CLI** — `npm install -g @shopify/cli@latest --offline=false --prefer-online`
      (הדגל `--offline=false` נדרש כי המחשב מוגדר offline)
- [ ] **GitHub CLI** (אופציונלי, לחיבור repo) — `gh --version`

## ב. גישה לחנות הלקוח (לכל לקוח)
חובה: **Admin API access token** (`shpat_...`) עם ה-scopes הנכונים.

### בחנות חדשה (Dev Dashboard)
1. Admin → Settings → Apps → **Build apps in Dev Dashboard** → Create app.
2. הגדר **Access scopes** (לפי הצורך):
   ```
   read_products,write_products,
   read_content,write_content,
   read_themes,write_themes,
   read_publications,write_publications,
   read_online_store_navigation,write_online_store_navigation
   ```
3. **Release** → **Install app** על החנות.
4. ב-Settings של האפליקציה: העתק **Client ID** + **Secret**.
5. הפק Admin token (פג כל 24h, מתחדש מהפקודה):
   ```powershell
   $b = @{ client_id=$env:SHOPIFY_CLIENT_ID; client_secret=$env:SHOPIFY_CLIENT_SECRET; grant_type="client_credentials" } | ConvertTo-Json
   Invoke-RestMethod -Uri "https://<store>.myshopify.com/admin/oauth/access_token" -Method Post -Body $b -ContentType "application/json"
   ```

### לעבודה על Theme בלבד (חלופה פשוטה)
התקן את אפליקציית **Theme Access** הרשמית → מקבל סיסמת `shptka_` ל-CLI.

## ג. קובץ `.env` (ראה .env.example)
צור `.env` בתיקיית הלקוח. **מוגן ב-`.gitignore` — לעולם לא נכנס ל-Git.**

## ד. נכסים מהלקוח
- [ ] לוגו (וקטורי), תמונות מוצר, טקסטים, צבעים/פונטים, גישה לדומיין.

## ה. צ'קליסט "מוכן לפיתוח"
- [ ] CLI מותקן ומחובר  [ ] `.env` מלא וה-token עובד (בדיקת `shop.json`)
- [ ] Git מאותחל + repo  [ ] PRD מאושר ע"י הלקוח  [ ] נכסים התקבלו
