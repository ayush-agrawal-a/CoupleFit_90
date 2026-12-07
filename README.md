# CoupleFit 90
Private two-person fitness journal, 7 Dec 2026–28 Feb 2027. React/Vite/Tailwind, hash routing, relative assets. No paid AI API required.

## Start locally
Install Node 22, then `npm install`, `npm run dev`. Open the printed URL. Local mode has two switchable profiles and browser-only storage. Do not clear browser data without exporting. Photos consume browser quota; cloud mode is preferable for photos.

## Publish on GitHub Pages
1. Create a GitHub repository and upload the **contents** of this folder (including hidden `.github/workflows/deploy.yml`). Never upload your backups, photos or secrets.
2. In repository Settings > Pages choose GitHub Actions as source. Push to main. The included workflow installs dependencies, builds and publishes dist. Check Actions for errors and open the published URL.
3. On Android Chrome use menu > Add to Home screen (or Install if offered). Internet is required; no offline service worker is included.

## Connect Supabase (optional, required for two-phone sync)
1. Create a free Supabase project. Run `supabase.sql` once in SQL Editor.
2. In Authentication > Users create two users with distinct emails and strong passwords; confirm emails in the admin interface. Copy their UUIDs. Disable public signup if not needed.
3. Run the commented membership INSERT at the bottom of the SQL file after replacing both UUID placeholders and removing the comment prefix. Keep the same couple UUID for both.
4. On each phone open Settings, enter project URL and public anon/publishable key (never service_role or secret key), save, sign in with the respective account. Use Refresh sync on Today to retrieve partner updates. Records are readable only by the paired accounts; photos are private to their owner. No account can write partner records.
5. Test: log a meal on phone A, refresh phone B; verify Partner Pulse. Sign out and confirm no cloud data is shown. Local records do not migrate automatically; set up cloud before logging if possible. Avoid simultaneous edits to the same profile/date on different devices (last write wins).

## Daily workflow
Select date, log meals via quick foods, manual entry or copied ChatGPT prompt + JSON import. Review estimates. Record steps/walking, workout sets, rest timer and completion. Use Progress for measurements, photos and weekly review prompt. Paste the coach review and adjust local targets only after reviewing trends. Target changes are device-local. The Plan tab contains default menu and progression. Free ChatGPT image limits vary; manual entry always works.

## Known limitations / verification
Source delivered, not a live deployment. Dependencies could not be installed in the build environment; production build and end-to-end Supabase testing remain to be performed. The GitHub workflow is the first build check. No OpenAI key field or direct API integration by design. Database uses daily JSON records instead of the proposed normalized tables, to simplify the two-person MVP. No automatic wearable sync, push notifications, offline cloud sync, automated AI or automatic calorie changes. Grocery checklist is temporary. Meal/progress photo removal from a record does not delete the stored object; remove unused objects through Supabase Storage admin. Local data export is JSON; restore/import is not implemented. Cloud mode requires manual refresh for partner updates. Food values are approximate; confirm recipes and labels. Waist values are user-reported and not used for calorie targets. Free service limits and policies may change.
