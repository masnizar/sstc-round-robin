-- SSTC singles round robin: run this once in Supabase > SQL Editor.
-- 1. Change 'CHANGE-ME' on the line marked PIN to your club PIN.
-- 2. Press Run.

-- Results table: everyone can read, nobody can write directly.
create table if not exists public.matches (
  id text primary key check (id ~ '^[AB]_[0-9]+_[0-9]+$'),
  g  text not null check (g in ('A', 'B')),
  a  int  not null check (a >= 1),
  b  int  not null check (b > a),
  s1 int  not null check (s1 between 0 and 9),
  s2 int  not null check (s2 between 0 and 9),
  tb boolean not null default false,
  at bigint not null,
  check (s1 <> s2)
);
alter table public.matches enable row level security;
drop policy if exists "everyone reads results" on public.matches;
create policy "everyone reads results" on public.matches for select using (true);
revoke insert, update, delete on public.matches from anon, authenticated;
grant select on public.matches to anon, authenticated;

-- The club PIN lives in a schema the website cannot see.
create schema if not exists private;
create table if not exists private.settings (id int primary key default 1 check (id = 1), pin text not null);
insert into private.settings (id, pin) values (1, 'CHANGE-ME')   -- PIN
  on conflict (id) do update set pin = excluded.pin;

-- Saving and clearing go through these functions, which check the PIN.
create or replace function public.check_pin(p_pin text) returns boolean
language sql security definer set search_path = '' as $$
  select exists (select 1 from private.settings where pin = p_pin);
$$;

create or replace function public.save_match(p_pin text, p_id text, p_s1 int, p_s2 int, p_tb boolean)
returns void language plpgsql security definer set search_path = '' as $$
begin
  if not public.check_pin(p_pin) then raise exception 'wrong pin'; end if;
  insert into public.matches (id, g, a, b, s1, s2, tb, at)
  values (p_id, split_part(p_id, '_', 1), split_part(p_id, '_', 2)::int, split_part(p_id, '_', 3)::int,
          p_s1, p_s2, coalesce(p_tb, false), (extract(epoch from now()) * 1000)::bigint)
  on conflict (id) do update set s1 = excluded.s1, s2 = excluded.s2, tb = excluded.tb, at = excluded.at;
end $$;

create or replace function public.clear_match(p_pin text, p_id text)
returns void language plpgsql security definer set search_path = '' as $$
begin
  if not public.check_pin(p_pin) then raise exception 'wrong pin'; end if;
  delete from public.matches where id = p_id;
end $$;

revoke all on function public.check_pin(text), public.save_match(text, text, int, int, boolean), public.clear_match(text, text) from public;
grant execute on function public.check_pin(text), public.save_match(text, text, int, int, boolean), public.clear_match(text, text) to anon, authenticated;

-- Live updates on every phone.
do $$ begin
  alter publication supabase_realtime add table public.matches;
exception when duplicate_object then null; end $$;
