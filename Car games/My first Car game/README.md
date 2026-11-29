# The Singirala Brothers Arcade

A mobile-friendly car game for Advaith, Abhay, and friends. Each visitor enters a display name, and everyone can see the same global top 10 scores.

## Shared leaderboard

The live arcade uses Supabase to share the top 10 scores across visitors. Saving a new driver name adds a zero-score entry; their best score is shown with their name after they play. If that entry is below the global top 10, it is still shown to that driver. Each submitted score includes the player's display name. The project URL and browser-safe publishable key are configured in `index.html`.
Top-score entries show the date and time in each visitor's local time zone.

The public key is intended for browser use. Never put a `service_role` or secret key in this website. To set up another project, create one at [Supabase](https://supabase.com/) and run `supabase-setup.sql` in its SQL Editor. The SQL enables row-level security and allows anonymous visitors to read and submit scores for the `car-dash` game.

If Supabase was set up before zero-score entries were added, run the updated `supabase-setup.sql` again to allow names to be listed with a score of 0.

Leaderboard names and scores are public. Anonymous score submissions are suitable for a casual competition, not a cheat-proof tournament.

## Play on a phone
Open the public arcade at <https://sainathsingirala.github.io/Advaith-Abhaynath-Singirala/>. Choose a driver name, tap **Save name**, and swipe left or right across the road or use the on-screen arrows to steer. Scores from the shared leaderboard are public. Anonymous scores are suitable for a casual competition, not a cheat-proof tournament.
