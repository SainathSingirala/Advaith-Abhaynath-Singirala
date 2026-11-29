# The Singirala Brothers Arcade

A mobile-friendly car game for Advaith, Abhay, and friends. Each visitor chooses a display name; the game remembers that name in their browser. The global leaderboard can show the top 10 scores from all visitors when Supabase is configured.

## Shared leaderboard setup

The site is static, so scores cannot be shared between visitors until a database is connected.

1. Create a project at [Supabase](https://supabase.com/).
2. In its SQL Editor, run `supabase-setup.sql`. This also updates an existing `game_scores` table to allow player-entered names.
3. In the Supabase API settings, copy the **Project URL** and the **anon/public key**.
4. In `index.html`, replace `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_ANON_KEY` with those values.
5. Commit and push the update. The GitHub Pages workflow will publish it.

The anon/public key is designed for browser use. Never put a `service_role` key in this website. The SQL enables row-level security and allows anonymous visitors to read and submit scores for the `car-dash` game.

Until Supabase is configured, names and scores are saved only in the visitor's browser. They will not appear on other devices or to other visitors.

## Play on a phone

Open the public arcade at <https://sainathsingirala.github.io/Advaith-Abhaynath-Singirala/>. Choose a driver name, tap **Save name**, and use the on-screen arrows to steer. Scores from the shared leaderboard are public. Anonymous scores are suitable for a casual competition, not a cheat-proof tournament.
