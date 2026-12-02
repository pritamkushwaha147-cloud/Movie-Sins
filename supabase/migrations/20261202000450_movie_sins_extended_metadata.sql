alter table public.titles
 add column if not exists director text,
 add column if not exists cast_names text,
 add column if not exists backdrop_url text,
 add column if not exists tmdb_rating numeric(3,1),
 add column if not exists tmdb_id text;
drop policy if exists "Admins send notifications" on public.user_notifications;
create policy "Admins send notifications" on public.user_notifications for insert to authenticated
with check (exists(select 1 from public.user_roles r where r.user_id=(select auth.uid()) and r.role='admin'));
