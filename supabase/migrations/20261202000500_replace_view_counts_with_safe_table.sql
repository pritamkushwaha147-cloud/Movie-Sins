drop view if exists public.title_view_counts;
create table if not exists public.title_view_counts (title_id uuid primary key references public.titles(id) on delete cascade, view_count bigint not null default 0);
alter table public.title_view_counts enable row level security;
drop policy if exists "Public can read title view totals" on public.title_view_counts;
create policy "Public can read title view totals" on public.title_view_counts for select to anon, authenticated using(true);
grant select on public.title_view_counts to anon, authenticated;
create schema if not exists internal;
revoke all on schema internal from public, anon, authenticated;
create or replace function internal.bump_title_view_count() returns trigger language plpgsql security definer set search_path='' as $$
begin
 insert into public.title_view_counts(title_id,view_count) values(new.title_id,1)
 on conflict(title_id) do update set view_count=public.title_view_counts.view_count+1;
 return new;
end;
$$;
revoke all on function internal.bump_title_view_count() from public,anon,authenticated;
drop trigger if exists bump_title_view_count_after_insert on public.title_views;
create trigger bump_title_view_count_after_insert after insert on public.title_views for each row execute function internal.bump_title_view_count();
