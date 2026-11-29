create table if not exists public.game_scores (
  id bigint generated always as identity primary key,
  player_name text not null,
  game text not null
    check (game = 'car-dash'),
  score integer not null
    check (score between 0 and 10000000),
  created_at timestamptz not null default now()
);

alter table public.game_scores
  drop constraint if exists game_scores_score_check;

alter table public.game_scores
  add constraint game_scores_score_check
  check (score between 0 and 10000000);

alter table public.game_scores
  drop constraint if exists game_scores_player_name_check;

alter table public.game_scores
  add constraint game_scores_player_name_check
  check (char_length(btrim(player_name)) between 1 and 20);

alter table public.game_scores enable row level security;

create index if not exists game_scores_leaderboard_idx
  on public.game_scores (game, score desc, created_at asc);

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
    char_length(btrim(player_name)) between 1 and 20
    and player_name = btrim(player_name)
    and game = 'car-dash'
    and score between 0 and 10000000
  );

grant select, insert on public.game_scores to anon, authenticated;
grant usage, select on sequence public.game_scores_id_seq to anon, authenticated;
