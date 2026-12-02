# Movie Sins

Responsive multi-page movie and web-series discovery website built with React, Vite and Supabase.

## Included features
- Home, Movies, Web Series, title detail, account, request and admin routes
- Search by title, genre, language, type, director and cast; year, genre, language and quality filters
- Newest, oldest, A–Z and most-viewed sorting
- Featured titles, posters, backdrops, trailers, metadata, cast/director and TMDB rating fields
- Email/password sign-up and sign-in; Google OAuth button (Google provider must be enabled in Supabase)
- User profiles, watchlists, ratings/reviews, recently viewed records and notification inbox
- Movie/series requests and admin status management
- Admin-only title publishing, editing, deletion, bulk JSON import and multiple content links
- TMDB search/import helper (requires your own TMDB API key; stored in this browser's localStorage)
- Web-series season and episode management
- Admin view analytics and user announcements
- PWA manifest, app icon and offline shell caching
- SEO title/description metadata and Open Graph defaults
- Supabase Row Level Security on user-generated and admin-managed tables

## Supabase
Project: `qlzwvlxsrjjfrpesmdoo`

The live project has the feature tables and RLS policies applied. New schema is tracked in `supabase/migrations/`.

### Required configuration
- Frontend Supabase URL and publishable key: `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY`
- Enable Google provider in Supabase Authentication → Sign In / Providers and configure its OAuth client credentials and redirect URLs before Google sign-in can work.
- Create a TMDB API key in your TMDB account and enter it in Admin → TMDB metadata import.
- Admin accounts must have a row in `public.user_roles` with `role = 'admin'`.

Never put a Supabase service-role or secret key in frontend code. The browser only uses a publishable key; RLS enforces access.

## Local development
1. Copy `.env.example` to `.env`.
2. Set the Supabase URL and publishable key.
3. Run `npm install` and `npm run dev`.
4. Run `npm run build` before deployment.

## Deployment
Build command: `npm run build`; output directory: `dist`.
A GitHub Actions build workflow has been added to run the production build on pushes and pull requests.

## Important implementation notes
- Link checking from a browser cannot reliably determine the status of arbitrary cross-origin URLs. The current checker reports these as inconclusive rather than claiming they are healthy. Accurate scheduled checks need a server-side worker/Edge Function with SSRF protections.
- PWA shell assets are cached; Supabase data and third-party images are not guaranteed to be available offline.
- Google OAuth needs provider credentials and a configured callback URL.
- TMDB import currently fills searchable title metadata; enrich cast/crew further from the TMDB detail/credits endpoint if required.
- Use only movie/video URLs that you own or are authorized to distribute. The site is a catalogue and link-management app, not a source of unauthorized media.
