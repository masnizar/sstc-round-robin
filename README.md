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
| `firebase-config.js` | Your Firebase web config (empty until you set it up) |
| `firestore.rules` | Database rules: everyone reads, only phones with the club PIN write |

The page saves scores in Firebase when `firebase-config.js` is filled in. Without it, each browser keeps its own scores.

## Set up the shared score sheet (once, about 10 minutes)

1. Go to <https://console.firebase.google.com>. Choose **Create a project** and name it, for example `sstc-round-robin`. You can turn Google Analytics off.
2. Turn on anonymous sign-in. Open **Build > Authentication > Get started > Sign-in method**, then enable **Anonymous**.
3. Create the database. Open **Build > Firestore Database > Create database**, pick a location near you (for example `asia-southeast1`, Singapore), and start in **production mode**.
4. Add the rules. In Firestore, open the **Rules** tab, replace everything with the contents of `firestore.rules`, and press **Publish**.
5. Set the club PIN. In Firestore, open the **Data** tab and choose **Start collection**:
   - Collection ID: `config`
   - Document ID: `secret`
   - Field: `pin`, type **string**, value: your PIN, for example `2627`
6. Register the web app. Open **Project settings** (the gear icon) > **Your apps**, click the web icon `</>`, and give it a name. Copy the `firebaseConfig` values into `firebase-config.js`:

   ```js
   window.SSTC_FIREBASE = {
     apiKey: "…",
     authDomain: "….firebaseapp.com",
     projectId: "…",
     appId: "…"
   };
   ```

7. Allow the website. Go to **Authentication > Settings > Authorized domains** and add `masnizar.github.io`.
8. Commit and push `firebase-config.js`, then open the site.
9. Load the existing results. On first open the sheet is empty, and a **Load the 11 results from the paper sheets** button appears. Press it and enter the PIN.

The Firebase config values are not secret: they only identify the project. Writing is protected by the rules and the PIN, and the PIN is never shown to visitors.

## Entering scores from a phone

1. Open the site and press **Enter a score**.
2. Pick the player and the opponent.
3. Tap a quick score (4–0 … 3–4) or set the games with − and +. A 4–3 score ticks tiebreak automatically.
4. Press **Save**. The first save on each phone asks for the club PIN.

## Change the PIN

Edit `config/secret` → `pin` in the Firebase console. Phones that already entered the old PIN stay unlocked. To lock them out, delete the documents in the `unlock` collection.
