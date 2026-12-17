-- Krillion scores: run this once in Supabase → SQL Editor → New query → Run

create table if not exists public.scores (
  id          text primary key,
  player      text    not null check (char_length(player) between 1 and 30),
  score       numeric not null,
  date        date    not null,
  puzzle      integer,
  tiles       text    not null default '' check (char_length(tiles) <= 40),
  note        text    not null default '' check (char_length(note) <= 80),
  device      text,
  created_ms  bigint  not null default (extract(epoch from now()) * 1000)::bigint
);

-- Row Level Security: anyone with the site can read, add and remove scores.
-- (Fine for a group of friends; nobody can change the table itself.)
alter table public.scores enable row level security;

drop policy if exists "read scores"   on public.scores;
drop policy if exists "add scores"    on public.scores;
drop policy if exists "remove scores" on public.scores;

create policy "read scores"   on public.scores for select to anon using (true);
create policy "add scores"    on public.scores for insert to anon with check (true);
create policy "remove scores" on public.scores for delete to anon using (true);

grant select, insert, delete on public.scores to anon;
