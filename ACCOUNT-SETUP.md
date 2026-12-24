# Warframe Collection Archive 1.5 — Accounts & Cloud Saves

This release adds email/password registration, Google OAuth, password-reset email, optional display names, automatic cloud saves, per-user row security, and first-login migration of browser-local progress.

## 1. Create a free Supabase project
Create a project at https://supabase.com/dashboard. In Project Settings → API (or API Keys), copy the Project URL and publishable/anon key. Never put a `service_role` or secret key in browser code.

## 2. Create the private progress table
Open SQL Editor → New query and run all of `supabase/schema.sql`. Row Level Security ensures authenticated players can read, insert, and update only their own `user_id` row. Do not disable RLS.

## 3. Configure local environment
Copy `react-app/.env.example` to `react-app/.env.local` and fill in `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`.

## 4. Configure authentication
In Supabase Authentication → URL Configuration, set Site URL to your Pages URL (for example `https://YOUR-PROJECT.pages.dev`) and add it to Redirect URLs. During local development add `http://localhost:5173/**`. Enable the Email provider.

For Google login: create an OAuth 2.0 Web application in Google Cloud Console. Add the Supabase callback URL shown under Authentication → Providers → Google to the Google authorized redirect URIs. Copy the Google Client ID and Client Secret into the Supabase Google provider settings and enable it. Add the Cloudflare Pages URL to Supabase allowed redirect URLs.

Password reset uses Supabase email. Ensure the Pages URL is allowed as a redirect and configure email templates as desired. If email confirmation is enabled, new users must confirm their email before their first login.

## 5. Cloudflare Pages configuration
In your Pages project Settings → Environment variables, add the same `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` values for Production (and Preview if used), then redeploy.
When repository root is `orbital-v13-work`, use Root directory `react-app`, Build command `npm run build`, and output directory `dist`.

## Save and migration behaviour
- Guests continue to save in this browser.
- On first sign-in, if the account has no cloud record, this browser's local progress is migrated.
- If the account already has cloud progress, that cloud copy is loaded rather than overwritten by local guest data.
- After login, changes are automatically saved to the signed-in user's private row.
- Google login only works after the Google OAuth provider has been configured.
- The app uses only the public publishable/anon key in the browser; never expose a service-role key.
- Free Supabase projects have usage quotas and may pause after inactivity. Check current plan limits before opening the tracker to a large community.
