create table if not exists public.game_scores (
  id bigint generated always as identity primary key,
  player_name text not null
    check (player_name in ('Advaith', 'Abhay')),
  game text not null
    check (game = 'car-dash'),
  score integer not null
    check (score between 1 and 10000000),
  created_at timestamptz not null default now()
);

alter table public.game_scores enable row level security;

drop policy if exists "Public can read game scores" on public.game_scores;
create policy "Public can read game scores"
  on public.game_scores
  for select
  to anon, authenticated
  using (true);

drop policy if exists "Public can submit game scores" on public.game_scores;
create policy "Public can submit game scores"
  on public.game_scores
  for insert
  to anon, authenticated
  with check (
    player_name in ('Advaith', 'Abhay')
    and game = 'car-dash'
    and score between 1 and 10000000
  );

grant select, insert on public.game_scores to anon, authenticated;
grant usage, select on sequence public.game_scores_id_seq to anon, authenticated;
