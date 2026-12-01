# Socializer

An interactive, responsive meetup planner for friends. Meetup venues, expenses, and participants are loaded from Supabase and cached in the browser (`localStorage`) for offline/fallback use.

## Supabase setup

This project uses the browser-side Supabase setup from the `supabase` branch of [k-zyra/garden-hub](https://github.com/k-zyra/garden-hub).

1. In the Supabase SQL Editor, run `sql/supabase.sql`, then `sql/supabase_seed.sql` to create the Socializer tables and add example data.
2. Set your project URL and **publishable** key in `js/supabase-config.js`. Never put a `service_role` key in browser code.
3. The included example Row Level Security policies allow public read, insert, and update access. This is suitable only for demo data; use Supabase Auth and stricter policies before storing private meetup information.

The seed script resets its example rows when run again, so run it once for initial data.

## Deploying to GitHub Pages

1. Commit and push the files to the `main` branch:

```bash
git add .
git commit -m "Create meetup planner"
git push origin main
```

2. Open **Settings → Pages** in the repository.
3. Under **Build and deployment**, set **Source** to **Deploy from a branch**.
4. Select the `main` branch and the `/ (root)` folder, then click **Save**.
5. Wait for the site to be published. It will be available at `https://<username>.github.io/<repository-name>/`.

The repository does not require a build process. Project files are organized as follows:

- `index.html` — page structure,
- `css/` — stylesheets,
- `js/` — JavaScript and initial data,
- `sql/` — Supabase schema and demo data,
- `README.md` — setup and deployment instructions.
