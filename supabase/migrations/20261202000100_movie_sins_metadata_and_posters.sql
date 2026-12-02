alter table public.titles
  add column if not exists metadata_url text,
  add column if not exists quality text,
  add column if not exists file_size text,
  add column if not exists is_featured boolean not null default false;

insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('poster-images','poster-images',true,10485760,array['image/jpeg','image/png','image/webp','image/avif'])
on conflict (id) do update set public=excluded.public,file_size_limit=excluded.file_size_limit,allowed_mime_types=excluded.allowed_mime_types;

drop policy if exists "Admins can upload poster images" on storage.objects;
create policy "Admins can upload poster images" on storage.objects for insert to authenticated
with check (bucket_id='poster-images' and exists(select 1 from public.user_roles r where r.user_id=(select auth.uid()) and r.role='admin'));

drop policy if exists "Admins can update poster images" on storage.objects;
create policy "Admins can update poster images" on storage.objects for update to authenticated
using (bucket_id='poster-images' and exists(select 1 from public.user_roles r where r.user_id=(select auth.uid()) and r.role='admin'))
with check (bucket_id='poster-images' and exists(select 1 from public.user_roles r where r.user_id=(select auth.uid()) and r.role='admin'));

drop policy if exists "Admins can delete poster images" on storage.objects;
create policy "Admins can delete poster images" on storage.objects for delete to authenticated
using (bucket_id='poster-images' and exists(select 1 from public.user_roles r where r.user_id=(select auth.uid()) and r.role='admin'));

drop policy if exists "Admins can view poster objects" on storage.objects;
create policy "Admins can view poster objects" on storage.objects for select to authenticated
using (bucket_id='poster-images' and exists(select 1 from public.user_roles r where r.user_id=(select auth.uid()) and r.role='admin'));
