# Survey

Static survey on GitHub Pages, responses stored in Supabase.

- Survey: `https://<user>.github.io/Survey/`
- Admin (results + CSV download): `https://<user>.github.io/Survey/#admin`

## Setup
1. Create a Supabase project. SQL Editor: run `supabase/schema.sql`.
2. Authentication > Users > Add user (your admin email + password, auto-confirm).
3. Authentication > Sign In / Providers > Email: turn OFF "Allow new users to sign up".
4. Put Project URL + anon key (Project Settings > API) in `config.js`.
5. Push to GitHub; Settings > Pages > Deploy from branch `main` / root.
