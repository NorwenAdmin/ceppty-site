# ceppty-site

Website of the Ceppty app — `ceppty.nl`: home, privacy policy and support, nl (`/`) and en (`/en/`). There is no app code here.

Vue 3 + Vite; pages are prerendered to plain HTML (`vite-ssg`) and hydrated in the browser (D-290 in the app repository). Hosted on our VPS in the EU, nginx serves `dist/` (D-270).

## Rules

- **No cookies and no `localStorage`** — no consent banner needed. The language is set by the address only.
- **No analytics or counters.**
- **Nothing from third-party domains:** fonts come from `@fontsource` (bundled into the build), images from `public/`. No embedded widgets.
- **The policy text** (`src/content/Privacy*.vue`) is a legal text: change it only together with the app's `docs/store-privacy.md`.
- **App Store and Google Play badges** — their slots are in `src/components/StoreBadges.vue`; the official files are added once the app is in the stores.

## Commands

```bash
npm ci
npm run dev       # local, http://localhost:5173
npm run build     # the finished site in dist/
npm run preview   # preview the build
```

## Deployment

The finished site is on the server in `/srv/ceppty/site` (D-270); nginx serves it as is. `dist/` is not committed.

### Automatic (the server pulls `main`)

GitHub Actions is not used. Every 5 minutes a timer on the VPS checks `main`; if there is a new commit, it builds the site and swaps it in (`deploy/update-site.sh`). No keys needed: the repository is public.

One-time setup (as root; needs `git`, `rsync`, Node.js 20+ and the `ceppty` user):

```bash
curl -fsSL https://raw.githubusercontent.com/NorwenAdmin/ceppty-site/main/deploy/update-site.sh -o /srv/ceppty/update-site.sh
chmod 755 /srv/ceppty/update-site.sh
mkdir -p /srv/ceppty/site /srv/ceppty/site-src /srv/ceppty/.home && chown ceppty:ceppty /srv/ceppty/site /srv/ceppty/site-src /srv/ceppty/.home
curl -fsSL https://raw.githubusercontent.com/NorwenAdmin/ceppty-site/main/deploy/ceppty-site.service -o /etc/systemd/system/ceppty-site.service
curl -fsSL https://raw.githubusercontent.com/NorwenAdmin/ceppty-site/main/deploy/ceppty-site.timer -o /etc/systemd/system/ceppty-site.timer
systemctl daemon-reload && systemctl enable --now ceppty-site.timer
systemctl start ceppty-site.service && journalctl -u ceppty-site.service -n 20
```

The script does not update itself: after changing `deploy/update-site.sh`, run the first two lines again.
