# wonderowl.com.au

The Wonder Owl Pty Ltd website: one static page (index.html, styles.css) served by GitHub Pages
from `main`. Merging to `main` publishes the live site within a few minutes.

- Fonts, all served from this site (no Google Fonts or other outside font service): the system
  serif for the headline and the system sans-serif for the company text; Outfit 700/800 and DM Sans
  400/500 (fonts/, SIL Open Font License, the same files the interestingly app uses) for the
  interestingly card.
- Story covers: not on the site yet. A row of three goes under the card's tinted panel in its own PR
  before launch (`.covers` in styles.css is ready; put the images in `covers/`).
- Security: a Content-Security-Policy and a Referrer-Policy are set as `<meta>` tags in index.html.
  GitHub Pages can't send custom headers, so HSTS, X-Frame-Options (clickjacking), X-Content-Type-Options
  and Permissions-Policy can't be added while the site is on GitHub Pages. If the CSS changes, bump
  the `?v=` on the stylesheet link so browsers fetch the new file.
