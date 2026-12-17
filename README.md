# Krillion scores

A leaderboard and stats site for our Krillion games. Everyone pastes their share text from their own phone.

It's one file (`index.html`) hosted free on GitHub Pages, and scores are stored in a free Supabase database.

## Setup (about 10 minutes, one time)

### 1. Make the database (Supabase)
1. Go to https://supabase.com and sign up (free).
2. Click **New project**. Give it any name (e.g. `krillion`), set a database password (save it somewhere, you won't need it for this), pick a region near you, and click **Create**. Wait a minute or two for it to finish.
3. In the left sidebar open **SQL Editor** → **New query**. Paste everything from `setup.sql`, then click **Run**. It should say "Success. No rows returned".
4. Open **Project Settings** (gear icon) → **API** (or **Data API** / **API Keys**). Copy two things:
   - **Project URL**: looks like `https://abcdefgh.supabase.co`
   - **anon public** key (it may be called the **publishable** key). Do **not** use the `service_role` / secret key.

### 2. Connect the site to the database
Open `index.html`, find these two lines near the top of the main script, and paste your values between the quotes:

```js
const SUPABASE_URL = 'PASTE_PROJECT_URL_HERE';
const SUPABASE_KEY = 'PASTE_ANON_PUBLIC_KEY_HERE';
```

The anon key is meant to be public, so it's fine for it to sit in a public GitHub repo. The database rules in `setup.sql` decide what it can do: read, add and remove scores.

### 3. Put it on GitHub Pages
1. Create a new **public** repository on GitHub (e.g. `krillion-scores`) and upload `index.html` to it.
2. In the repo, go to **Settings** → **Pages**. Under **Build and deployment**, set Source to **Deploy from a branch**, Branch **main**, folder **/ (root)**, and click **Save**.
3. After a minute your site is live at `https://YOUR-USERNAME.github.io/krillion-scores/`.

Send that link to your friends. No sign-in needed.

## Notes
- Anyone with the link can add or remove scores, so only share it with the group.
- The "Remove" button only shows on games entered from your own device.
- New scores from friends show up within about 20 seconds, or straight away when you reopen the page.
- Free Supabase projects pause after a week with no visits. If that happens, open the Supabase dashboard and click **Restore**.
