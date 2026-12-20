# wonderowl.com.au

The Wonder Owl Pty Ltd website: one static page (index.html, styles.css) served by GitHub Pages
from `main`. Merging to `main` publishes the live site within a few minutes.

- Fonts: the system sans-serif for text; Outfit 800 (fonts/, SIL Open Font License, copied from the
  interestingly.app site) for the interestingly wordmark only.
- Serif headline trial: add `class="serif"` to `<html>` (uses the system serif, no font file).
- Security: a Content-Security-Policy and a Referrer-Policy are set as `<meta>` tags in index.html.
  GitHub Pages can't send custom headers, so HSTS, X-Frame-Options (clickjacking), X-Content-Type-Options
  and Permissions-Policy can't be added while the site is on GitHub Pages. If the CSS changes, bump
  the `?v=` on the stylesheet link so browsers fetch the new file.
