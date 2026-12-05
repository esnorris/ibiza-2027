# Ibiza 2027 trip planner

Group planner for a late-summer 2027 Ibiza trip: vote on dates, comment, and heart club nights, boats and stays. No login needed; friends type their name.

- Site: https://esnorris.github.io/ibiza-2027/
- Hosting: GitHub Pages (main branch, root)
- Shared votes: Supabase (`votes` table, created by `setup.sql`)
- `config.js` holds the Supabase project URL and publishable key (safe to be public; row-level security controls access). Never put the secret or service_role key here.
