# Health Experts Connect — prototype

## Setup
1. Create a public GitHub repository `health-experts-connect`.
2. Upload `index.html` to the repository root.
3. Repository Settings > Pages > Deploy from a branch > main > /(root) > Save.
4. Create a Supabase project in an EU region.
5. In Supabase SQL Editor run `schema.sql`.
6. In `index.html`, replace `REPLACE_SUPABASE_URL` and `REPLACE_SUPABASE_PUBLISHABLE_KEY` with the project's URL and **publishable** key. Never use a service-role/secret key in the browser.
7. In Supabase Authentication > URL Configuration set Site URL and redirect allowlist to the actual GitHub Pages URL.
8. Invite experts through Supabase Authentication admin UI, verify credentials independently, then insert their user UUID, name and specialty into `public.experts` with `approved=true` using SQL Editor. Never let users self-approve.
9. Screen questions in Supabase Table Editor; change safe questions' status to `published`. Approved experts can answer immediately.
10. Test with fictional content only.

## Important launch blockers
This is a functional integration starter, NOT a production-ready medical service. Anonymous submissions lack CAPTCHA/rate limiting, a dedicated server-side privacy screening pipeline, consent records, data deletion workflow, notification service, audit logging, and formal security/GDPR review. Do not collect real health data until those are implemented and reviewed. Public GitHub Pages code is visible. Supabase Free projects may pause after inactivity. No external accounts or deployments are created by this package.
