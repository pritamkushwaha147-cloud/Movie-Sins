# Movie Sins

Multi-page movie and web-series information website built with React, Vite and Supabase.

## Features
- Home page with featured/trending and latest titles
- Separate Movies and Web Series routes
- Search, category sidebar and title detail pages
- Supabase email/password authentication
- Admin-only publishing backed by `public.user_roles`
- Separate metadata/about URL and content URL fields
- Poster URL or poster image upload to public `poster-images` bucket
- Database-backed publishing (not localStorage-only)

## Supabase setup
Configured for existing project `qlzwvlxsrjjfrpesmdoo` at `https://qlzwvlxsrjjfrpesmdoo.supabase.co`.
Existing tables: `public.titles`, `public.user_roles`. Existing RLS protects title writes to admins and allows public title reads.
The migration adds metadata fields and an admin-only poster upload bucket. It has been applied to the linked project.

## Local development
1. Copy `.env.example` to `.env`.
2. Set `VITE_SUPABASE_ANON_KEY` to the project's publishable key from Supabase Project Settings → API Keys.
3. Run `npm install` then `npm run dev`.

Never expose a Supabase service-role or secret key in frontend code.

## Admin access
Sign in at `/admin` with a Supabase Auth account whose UUID has role `admin` in `public.user_roles`. The app checks the role and database RLS enforces it independently.

## Hosting
Build command: `npm run build`; output directory: `dist`. Add the two Vite environment variables in the host's project settings.
