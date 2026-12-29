# Vinted Listing Check

A screening aid. PASS means "no red flags found", not "authentic".

## Setup
1. Create a Supabase project and install the Supabase CLI.
2. In this folder:

       supabase login
       supabase link --project-ref YOUR-PROJECT
       supabase db push
       supabase secrets set APP_PIN=choose-a-long-one APIFY_API_TOKEN=... GEMINI_API_KEY=... GEMINI_MODEL=gemini-3.8-flash APIFY_ACTOR_ID=randy-tools/vinted-scraper
       supabase functions deploy legit-check

3. Put your project reference in `docs/config.js`. Never put keys or the PIN there.
4. Push to GitHub. In Settings > Pages, deploy from branch `main`, folder `/docs`.
5. Optional: `supabase secrets set ALLOWED_ORIGIN=https://YOURNAME.github.io`

## Notes
- The limit is 20 attempts per day (UTC); failed checks count.
- Use a long PIN: wrong guesses are not rate limited.
- The default scraper had very few users when chosen. Another actor may need different input and output fields in `index.ts`.
- Vinted's terms restrict scraping.
