# SSTC singles round robin

Live score sheet for the SSTC singles round robin (19 December 2026 to 17 January 2027).

- **Group A**: 64 and under, 10 players
- **Group B**: 65 and over, 7 players

Tap a cell in the results grid, or press **Enter a score**, to record a match. Standings update for everyone at once.

**Scoring.** A win earns 2 points, a loss none. Players are ranked by points, then by wins among the tied players, then by game difference, then by games won. TB marks a match decided by tiebreak.

## Files

| File | What it is |
| --- | --- |
| `index.html` | The whole page: layout, scoring and storage |
| `supabase-config.js` | Your Supabase project URL and public key (empty until you set it up) |
| `supabase-setup.sql` | Creates the results table, the club PIN and the save functions |

The page saves scores in Supabase when `supabase-config.js` is filled in. Without it, each browser keeps its own scores.

## Set up the shared score sheet (once, about 10 minutes, free)

1. Go to <https://supabase.com>, choose **Start your project**, and sign in with GitHub.
2. Create a new project. Pick any name (for example `sstc-round-robin`), set a database password and keep it somewhere safe, pick the region **Southeast Asia (Singapore)**, and stay on the **Free** plan.
3. Open **SQL Editor** and choose **New query**. Paste all of `supabase-setup.sql`, replace `CHANGE-ME` with your club PIN, and press **Run**.
4. Open **Project Settings > API Keys** (and **Data API** for the URL). Copy the **Project URL** and the **publishable** key (older projects call it the **anon public** key) into `supabase-config.js`:

   ```js
   window.SSTC_SUPABASE = {
     url: "https://….supabase.co",
     key: "sb_publishable_…"
   };
   ```

   Never use the **secret** or **service_role** key here.
5. Commit and push `supabase-config.js`, then open the site.
6. Load the existing results. On first open the sheet is empty, and a **Load the 11 results from the paper sheets** button appears. Press it and enter the PIN.

The URL and the publishable key are not secret: visitors can only read results. Saving needs the PIN, and the PIN is checked inside the database and never sent to visitors.

A free Supabase project pauses after 7 days with no visits. Open the dashboard and press **Restore** if that happens.

## Entering scores from a phone

1. Open the site and press **Enter a score**.
2. Pick the player and the opponent.
3. Tap a quick score (4–0 … 3–4) or set the games with − and +. A 4–3 score ticks tiebreak automatically.
4. Press **Save**. The first save on each phone asks for the club PIN, and the phone remembers it.

## Change the PIN

In **SQL Editor** run `update private.settings set pin = 'NEW-PIN';`. Phones with the old PIN are asked for the new one at their next save.
