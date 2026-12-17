-- Supabase SQL Editor에서 실행하세요
create table if not exists public.scores (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) <= 10),
  score int not null check (score between 0 and 200),
  created_at timestamptz default now()
);
alter table public.scores enable row level security;
create policy "anyone can read" on public.scores for select using (true);
create policy "anyone can insert" on public.scores for insert with check (true);
