# Shopify Client Playbook 🛍️

ערכת מסמכים לניהול חנויות Shopify של לקוחות מרובים, בעבודה עם Claude Code.

## איך משתמשים בערכה

לכל **לקוח חדש**:
1. שכפלו את התיקייה הזו לתיקיית לקוח חדשה (`cp -r client-playbook clients/<client-name>`).
2. מלאו את [01-CLIENT-INTAKE.md](01-CLIENT-INTAKE.md) יחד עם הלקוח.
3. גזרו ממנו את [02-PRD-TEMPLATE.md](02-PRD-TEMPLATE.md) — מסמך הדרישות.
4. הקימו סביבה לפי [03-PREREQUISITES.md](03-PREREQUISITES.md) (טוקנים, `.env`, כלים).
5. עבדו לפי [04-WORKFLOW-SOP.md](04-WORKFLOW-SOP.md) (git, theme dev, publish).
6. ה-[CLAUDE.md](CLAUDE.md) כבר במקום — Claude Code יקרא אותו אוטומטית.

## סדר המסמכים

| # | קובץ | מתי |
|---|------|-----|
| 0 | `CLAUDE.md` | תמיד — מדריך ל-Claude Code |
| 1 | `01-CLIENT-INTAKE.md` | פגישת אפיון עם הלקוח |
| 2 | `02-PRD-TEMPLATE.md` | אחרי האפיון — מסמך דרישות |
| 3 | `03-PREREQUISITES.md` | לפני פיתוח — הקמת גישה |
| 4 | `04-WORKFLOW-SOP.md` | במהלך הפיתוח — נוהל יומיומי |
| - | `.env.example` | תבנית לקובץ הסודות |

## עיקרון מנחה
**עובדים בקוד + Git, לעולם לא ישירות על ה-Theme החי, ותמיד בודקים לפני פרסום.**
