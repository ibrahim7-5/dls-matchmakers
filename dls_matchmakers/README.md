# DLS MATCHMAKERS — Payment-free version

A responsive black-and-gold DLS tournament website. Payment and paid Premium activation have been removed for now, as requested. They can be added later.

## Hosting online (no localhost)

1. Extract this ZIP.
2. Upload the contents of the `dls_matchmakers` folder to a GitHub repository, keeping `index.html` and `netlify.toml` at the repository root.
3. Connect the repository to Netlify and deploy it. Netlify will host the static website; your computer does not need to stay on.

## Current features

- Browse tournaments
- Create League, Knockout, Group + Knockout and Friendly tournaments
- Free tournament capacity: up to 10 teams
- Join by tournament code
- Team and captain registration
- View registered teams
- Responsive black-and-gold design
- Demo mode for browser preview
- Supabase cloud database option for sharing tournaments across devices

## Premium status

Premium is displayed as **Coming Soon**. The future Premium plan is intended to allow tournaments up to 32 teams, additional formats and a Gold badge. There is currently no payment button, no payment processing, and no automatic Premium activation. The previous Paystack functions and payment secrets are not included in this package. Payment integration can be added later.

## Optional shared cloud database

1. Create a project at https://supabase.com/.
2. In Supabase SQL Editor, run the full `supabase-schema.sql` file.
3. In `index.html`, replace `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_ANON_KEY` with your Supabase Project URL and anon/publishable key.
4. In Supabase Authentication settings, no sign-in setup is needed for this payment-free version.
5. Redeploy the website.

Only use the public anon/publishable key in the browser. Never place a Supabase service-role key in `index.html` or a public repository.

## Notes

- Demo mode stores data only in the current browser. Supabase is needed for tournaments to be shared across different devices.
- The included starter database policies allow public tournament browsing, tournament creation up to 10 teams, and public team registration. Add organizer accounts and stricter controls before using it for a large public competition.
- Automatic fixtures, score submission, league standings, organizer-only editing, chat and moderation are not included yet.
