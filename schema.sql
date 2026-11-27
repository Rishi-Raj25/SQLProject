-- Run in a new Supabase project's SQL editor.
create table if not exists public.identity_totals (
 personality text primary key,
 total bigint not null default 0 check(total >= 0)
);
alter table public.identity_totals enable row level security;
revoke all on public.identity_totals from anon, authenticated;
create or replace function public.record_identity(p_personality text)
returns void language plpgsql security definer set search_path = '' as $$
begin
 if p_personality is null or p_personality not in ('SELECT','INSERT','UPDATE','DELETE','JOIN','DROP','CREATE','ALTER','ROLLBACK','COMMIT','WHERE','TRUNCATE','GRANT','REVOKE','GROUP BY','DISTINCT') then
 raise exception 'Invalid personality';
 end if;
 insert into public.identity_totals(personality,total) values(p_personality,1)
 on conflict(personality) do update set total=public.identity_totals.total+1;
end; $$;
create or replace function public.identity_stats()
returns table(personality text,total bigint) language sql stable security definer set search_path = '' as $$
 select personality,total from public.identity_totals order by total desc,personality;
$$;
revoke all on function public.record_identity(text) from public;
revoke all on function public.identity_stats() from public;
grant execute on function public.record_identity(text) to anon,authenticated;
grant execute on function public.identity_stats() to anon,authenticated;