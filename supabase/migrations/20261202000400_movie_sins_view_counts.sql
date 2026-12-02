create or replace view public.title_view_counts as
select title_id, count(*)::bigint as view_count
from public.title_views
group by title_id;
grant select on public.title_view_counts to anon, authenticated;
