# Lumière Jewels — צ'ק-ליסט הגדרה ידנית

מה שבוצע אוטומטית מסומן ב-✅. מה שנשאר דורש חשבון/אפליקציה חיצונית או תוכנית Shopify Plus.

## ✅ בוצע אוטומטית
- [x] חיבור Admin API (Dev Dashboard app `claude-setup`)
- [x] משיכת ערכת Horizon לפרויקט מקומי
- [x] פלטת יוקרה: שחור `#1A1A1A` / זהב `#D4AF37` / קרם `#FAFAFA`
- [x] פונטים: Cormorant Garamond (כותרות, מ-Google Fonts) + Lato (גוף, Shopify)
- [x] 6 קולקציות (טבעות, שרשראות, עגילים, צמידים, סטים, Custom Order)
- [x] 10 מוצרי דמה + variants + metafields (חומר/אבן/קרט/מוצא/משקל) + SKU + תגיות
- [x] 5 עמודים: About, Contact, Care Guide, FAQ, Custom Order
- [x] דחיפה ל-Theme לא-מפורסם "Lumiere Jewels"

## ⚠️ דורש פעולה ידנית (חשבונות / אפליקציות)

### תשלומים
- [ ] **Cardcom / Tranzila** — Settings → Payments → הוספת ספק סליקה ישראלי (דורש חשבון סוחר)
- [ ] **PayPal / Apple Pay** — Settings → Payments

### אפליקציות (Shopify App Store)
- [ ] **Klaviyo** — Email & SMS flows
- [ ] **Yotpo** — Reviews + UGC
- [ ] **Smile.io** — Loyalty / VIP
- [ ] **HubSpot** — CRM
- [ ] **SKULabs** — סנכרון מלאי רב-ערוצי
- [ ] **Shippo / Shippit** — תוויות משלוח + מעקב
- [ ] **Shopify Search & Discovery** (חינמי) — חיפוש predictive + פילטרים

### פיקסלים שיווקיים
- [ ] **Meta Pixel** — Settings → Customer events
- [ ] **TikTok Pixel**

### Plus-only (החנות כרגע על Basic)
- [ ] רב-מטבעיות מתקדמת (ILS/USD/EUR), Checkout Extensibility, Scripts

### SEO (חלק מובנה ב-Horizon)
- [x] Schema Product/Breadcrumb — מובנה ב-Horizon
- [ ] Meta title/description פר-עמוד — למלא ב-Admin
- [ ] Alt text לתמונות — למלא ב-Admin

## 🔑 חידוש Token (פג כל 24 שעות)
```powershell
$b = @{ client_id=$env:SHOPIFY_CLIENT_ID; client_secret=$env:SHOPIFY_CLIENT_SECRET; grant_type="client_credentials" } | ConvertTo-Json
Invoke-RestMethod -Uri "https://1bkj33-c1.myshopify.com/admin/oauth/access_token" -Method Post -Body $b -ContentType "application/json"
```
מומלץ לבצע **Rotate** ל-Client Secret ול-App automation token ב-Dev Dashboard בסיום.
