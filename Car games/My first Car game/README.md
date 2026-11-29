# The Singirala Arcade

A polished, mobile-friendly arcade website for the Singirala brothers, Advaith and Abhay. It includes a playable car-dodging game, separate player tabs, and a shared top-10 leaderboard for each player.

Scores are saved in the current browser automatically. This works without setup, but browser-saved scores are not shared across devices or visitors.

## Set up the shared leaderboard

1. Create a project at [Supabase](https://supabase.com/).
2. In the Supabase SQL Editor, run `supabase-setup.sql`.
3. In the project API settings, copy the **Project URL** and the **anon/public key**.
4. Open `index.html` and replace `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_ANON_KEY` near the top of its script.
5. Test the page from a local web server (for example, in this folder run `python -m http.server 8000`, then open `http://localhost:8000`).

The public anon key is intended for browser use. Never put a Supabase `service_role` key in this website. The SQL enables row-level security and only allows the two nicknames, Advaith and Abhay, and the `car-dash` game.

## Publish it

After connecting Supabase, publish this folder with a static web host such as Netlify, Cloudflare Pages, or GitHub Pages. These files are static; choose a host that can publish a plain HTML site. The website is not online until you complete this step and share its public URL. Without Supabase, the published game still works, but each visitor only sees scores saved in their own browser.

## Competition and privacy notes

The shared board is public and accepts anonymous score submissions, so it is suitable for a casual family competition, not a cheat-proof tournament. Anyone can submit a score under either player name. For stricter competition, add server-side score verification and abuse controls before publishing.

The full names entered in the page and scoreboard will be visible to anyone who can visit the public site. Consider using first names or nicknames if you prefer not to publish children's full names.
