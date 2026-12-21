# wonderowl.com.au

The Wonder Owl Pty Ltd website: one static page (index.html, styles.css), served by Cloudflare as
static files only (Workers static assets, project `wonderowl`, set in `wrangler.jsonc`), so it can
send real security headers. No Worker script runs, so requests are free. Moved from GitHub Pages on
21 Dec 2026; the DNS is on Cloudflare too (email still with VentraIP).

- Merging does **not** publish. Run `sh deploy-cloudflare.sh` after a merge (you click Allow in
  the browser; it signs out afterwards). It uploads only the site files.
- `_redirects`: `/privacy` and `/support` go to the app's pages on interestingly.app (301), so
  links already given out keep working.
- `404.html` is the not-found page (`not_found_handling: "404-page"`).
- The workers.dev test address is off (`"workers_dev": false`); if it's ever switched back on,
  `_headers` marks it noindex.

- Fonts, all served from this site (no Google Fonts or other outside font service): the system
  serif for the headline and the system sans-serif for the company text; Outfit 700/800 and DM Sans
  400/500 (fonts/, SIL Open Font License, the same files the interestingly app uses) for the
  interestingly card.
- Story covers: not on the site yet. A row of three goes under the card's tinted panel in its own PR
  before launch (`.covers` in styles.css is ready; put the images in `covers/`).
- Security: `_headers` sends HSTS, the Content-Security-Policy (with frame-ancestors),
  X-Frame-Options, X-Content-Type-Options, Referrer-Policy and Permissions-Policy on every response
  from Cloudflare. The CSP and Referrer-Policy `<meta>` tags stay in the pages as a backup;
  keep them matching `_headers`. If the CSS changes, bump the `?v=` on the stylesheet link in both
  pages so browsers fetch the new file.
