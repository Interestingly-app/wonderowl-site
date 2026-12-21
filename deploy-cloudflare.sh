#!/bin/sh
# Deploys wonderowl.com.au to Cloudflare as static files only (wrangler.jsonc: no Worker script).
# Copies only the site's own committed files from main, or from the branch you name (no README,
# CNAME or anything uncommitted) into .deploy/, signs in through the browser (you click Allow),
# deploys, then signs out straight away so no Cloudflare access stays on this Mac.
# Usage: sh deploy-cloudflare.sh                   (deploys main)
#        sh deploy-cloudflare.sh origin/<branch>   (deploys a branch's files, e.g. before its PR merges)
set -eu
REF="${1:-origin/main}"
cd "$(dirname "$0")"
export WRANGLER_SEND_METRICS=false
git fetch -q origin
rm -rf .deploy
mkdir .deploy
git archive "$REF" index.html 404.html styles.css logo.webp interestingly-icon.png _headers _redirects fonts | tar -x -C .deploy
echo "Deploying these files from $REF:"
(cd .deploy && find . -type f | sort)

npx wrangler login
npx wrangler deploy --config wrangler.jsonc || { npx wrangler logout; rm -rf .deploy; exit 1; }
npx wrangler logout
rm -rf .deploy
echo
echo "Deployed and signed out."
