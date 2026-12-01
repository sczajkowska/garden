create table if not exists public.socializer_venues (
  id text primary key,
  name text not null,
  description text not null default '',
  votes integer not null default 0 check (votes >= 0),
  icon text not null default '📍',
  voted boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.socializer_expenses (
  id text primary key,
  name text not null,
  detail text not null default '',
  amount numeric(12, 2) not null check (amount >= 0),
  created_at timestamptz not null default now()
);

create table if not exists public.socializer_people (
  id text primary key,
  name text not null,
  initials text not null default '',
  status text not null default 'Oczekuje'
    check (status in ('Potwierdzono', 'Oczekuje')),
  color text not null default '#c9d4c4',
  created_at timestamptz not null default now()
);

alter table public.socializer_venues enable row level security;
alter table public.socializer_expenses enable row level security;
alter table public.socializer_people enable row level security;

drop policy if exists "Socializer public read venues" on public.socializer_venues;
create policy "Socializer public read venues"
  on public.socializer_venues for select to anon, authenticated using (true);
drop policy if exists "Socializer public insert venues" on public.socializer_venues;
create policy "Socializer public insert venues"
  on public.socializer_venues for insert to anon, authenticated with check (true);
drop policy if exists "Socializer public update venues" on public.socializer_venues;
create policy "Socializer public update venues"
  on public.socializer_venues for update to anon, authenticated using (true) with check (true);

drop policy if exists "Socializer public read expenses" on public.socializer_expenses;
create policy "Socializer public read expenses"
  on public.socializer_expenses for select to anon, authenticated using (true);
drop policy if exists "Socializer public insert expenses" on public.socializer_expenses;
create policy "Socializer public insert expenses"
  on public.socializer_expenses for insert to anon, authenticated with check (true);
drop policy if exists "Socializer public update expenses" on public.socializer_expenses;
create policy "Socializer public update expenses"
  on public.socializer_expenses for update to anon, authenticated using (true) with check (true);

drop policy if exists "Socializer public read people" on public.socializer_people;
create policy "Socializer public read people"
  on public.socializer_people for select to anon, authenticated using (true);
drop policy if exists "Socializer public insert people" on public.socializer_people;
create policy "Socializer public insert people"
  on public.socializer_people for insert to anon, authenticated with check (true);
drop policy if exists "Socializer public update people" on public.socializer_people;
create policy "Socializer public update people"
  on public.socializer_people for update to anon, authenticated using (true) with check (true);
