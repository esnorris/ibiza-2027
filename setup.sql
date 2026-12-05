-- Run once in Supabase: SQL Editor > New query > paste > Run
create table if not exists public.votes (
  id text primary key check (char_length(id) <= 64),
  name text not null check (char_length(name) between 1 and 40),
  dates jsonb not null default '{}'::jsonb,
  likes jsonb not null default '{}'::jsonb,
  date_notes jsonb not null default '{}'::jsonb,
  note text not null default '' check (char_length(note) <= 500),
  updated_at timestamptz not null default now()
);

alter table public.votes enable row level security;

grant select, insert, update on public.votes to anon;

create policy "anyone can read votes" on public.votes for select to anon using (true);
create policy "anyone can add a vote" on public.votes for insert to anon with check (true);
create policy "anyone can update a vote" on public.votes for update to anon using (true) with check (true);

-- Live updates (the page also refreshes every 20 seconds as a fallback)
alter publication supabase_realtime add table public.votes;
