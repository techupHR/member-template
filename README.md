# Member Template — Sign up / Sign in / Approval / Database (Free)

Reusable template by Jobie. Copy this folder for any new project, change the design (colours, title, questions in `index.html` CONFIG), keep the system.

## What it does
- Sign up (name + email + password) → status **pending**
- Email confirmation to **applicant** (received, waiting approval) and **host** (new applicant, approve in Supabase)
- Host approves / removes members in Supabase Table Editor (status: pending / approved / removed)
- Sign in only works fully when **approved**; pending sees waiting message; removed cannot enter
- Answers saved to database table `answers`

## Free services used
1. **GitHub Pages** — hosting (free)
2. **Supabase** (free tier) — Auth + Postgres database
3. **Google Apps Script + Gmail** (free) — confirmation emails to host + applicant
   (or Supabase Auth email templates for applicant confirmation)

## Setup (once per project, ~15 min)
1. Create free project at supabase.com → SQL Editor → paste `supabase.sql` → Run.
2. Supabase → Settings → API: copy Project URL + anon public key into `index.html` CONFIG.
3. Supabase → Authentication → Providers → Email: ON. (Optional: GitHub provider ON for Login with GitHub.)
4. Google Apps Script: paste `email.gs`, Deploy → Web app → Execute as Me → Anyone. Copy URL into `index.html` CONFIG.emailScriptUrl.
5. Push `index.html` to GitHub repo → Settings → Pages → main / root.
6. Host approval: Supabase → Table Editor → profiles → change status pending → approved (or removed).

## Reuse for a new design
Edit only the CONFIG block + colours/questions in `index.html`. System code stays the same.
