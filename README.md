# wonderowl.com.au

The Wonder Owl Pty Ltd website: one static page (index.html, styles.css), moving from GitHub Pages
to Cloudflare (Workers static files, project `wonderowl`, set in `wrangler.jsonc`) so it can send
real security headers. Static files only: no Worker script runs, so requests are free.

- Until the domain moves, GitHub Pages serves `main` and merging publishes within a few minutes.
- On Cloudflare, merging does **not** publish: run `sh deploy-cloudflare.sh` after a merge
  (you click Allow in the browser; it signs out afterwards). It uploads only the site files.
- `404.html` is the not-found page (`not_found_handling: "404-page"`).
- The test address `wonderowl.<account>.workers.dev` sends `X-Robots-Tag: noindex` (see `_headers`).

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
