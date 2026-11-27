# SQL Identity / Queryverse
Mobile-first carnival quiz with 16 SQL-inspired personalities, five weighted questions, GSAP transitions, a Three.js database sculpture, downloadable PNG cards and anonymous PostgreSQL totals.

## Deploy tonight
1. Open Settings → Pages → Deploy from a branch. Select main and / (root), then Save.
2. Open the published URL shown by GitHub Pages. The quiz works without database setup. Internet access is needed for CDN animations/fonts; the quiz itself degrades gracefully.
3. Optional live data: create a Supabase project, run schema.sql in its SQL editor, and edit config.json with the project URL and public anon or publishable key. Never use a service-role or secret key. Commit changes. The dashboard is dashboard.html.
4. In NFC Tools, Write → Add a record → URL, paste the published quiz URL, then Write and tap each writable NFC card. Test on Android and iPhone. Keep a QR backup.

## Data and limitations
Nicknames stay on the visitor device; only the selected personality increments an aggregate counter. The dashboard is public and contains no personal records. Anonymous submissions can be repeated or automated; totals are informal carnival statistics, not verified unique attendance. For a public long-running deployment add server-side rate limiting. The personality quiz is entertainment, not a psychological assessment. SQL examples assume fictional tables and are not executed. JOIN, WHERE, GROUP BY and DISTINCT are SQL clauses/keywords rather than standalone commands.
