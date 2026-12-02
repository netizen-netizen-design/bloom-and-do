-- Bloom & Do: run this once in Supabase → SQL Editor → New query → Run.
-- It makes one "garden" row per person, and only that person can read or change it.

create table if not exists public.gardens (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.gardens enable row level security;

drop policy if exists "Read own garden"   on public.gardens;
drop policy if exists "Add own garden"    on public.gardens;
drop policy if exists "Change own garden" on public.gardens;
drop policy if exists "Remove own garden" on public.gardens;

create policy "Read own garden"   on public.gardens for select using (auth.uid() = user_id);
create policy "Add own garden"    on public.gardens for insert with check (auth.uid() = user_id);
create policy "Change own garden" on public.gardens for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Remove own garden" on public.gardens for delete using (auth.uid() = user_id);
