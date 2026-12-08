-- DLS MATCHMAKERS database (payment-free version)
-- Run this in Supabase Dashboard > SQL Editor.

create table if not exists public.tournaments (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  game text not null default 'DLS 27',
  format text not null default 'League',
  max_teams integer not null default 10 check (max_teams between 2 and 10),
  deadline date,
  host text not null,
  description text,
  code text not null unique,
  created_at timestamptz not null default now()
);

create table if not exists public.registrations (
  id uuid primary key default gen_random_uuid(),
  tournament_id uuid not null references public.tournaments(id) on delete cascade,
  team_name text not null,
  captain text not null,
  created_at timestamptz not null default now(),
  unique(tournament_id, team_name)
);

alter table public.tournaments enable row level security;
alter table public.registrations enable row level security;

drop policy if exists "Anyone can view tournaments" on public.tournaments;
create policy "Anyone can view tournaments" on public.tournaments
for select to anon, authenticated using (true);

drop policy if exists "Anyone can create tournaments" on public.tournaments;
drop policy if exists "Create free or premium tournaments" on public.tournaments;
create policy "Anyone can create tournaments up to 10 teams" on public.tournaments
for insert to anon, authenticated
with check (max_teams between 2 and 10);

drop policy if exists "Anyone can view registrations" on public.registrations;
create policy "Anyone can view registrations" on public.registrations
for select to anon, authenticated using (true);

drop policy if exists "Anyone can register a team" on public.registrations;
create policy "Anyone can register a team" on public.registrations
for insert to anon, authenticated with check (true);

grant select, insert on public.tournaments to anon, authenticated;
grant select, insert on public.registrations to anon, authenticated;
