#!/bin/sh
# Deploys wonderowl.com.au to Cloudflare Pages (project "wonderowl").
# Copies only the site's own committed files from main, or from the branch you name (no README,
# CNAME or anything uncommitted), creates the Pages project the first time, signs in through the browser (you click Allow), deploys, then signs out straight away so no
# Cloudflare access stays on this Mac.
# Usage: sh deploy-cloudflare.sh              (deploys main)
#        sh deploy-cloudflare.sh origin/<branch>  (deploys a branch's files, e.g. before its PR merges)
set -eu
REF="${1:-origin/main}"
cd "$(dirname "$0")"
export WRANGLER_SEND_METRICS=false
git fetch -q origin
OUT="$(mktemp -d)/site"
mkdir -p "$OUT"
git archive "$REF" index.html 404.html styles.css logo.webp interestingly-icon.png _headers fonts | tar -x -C "$OUT"
echo "Deploying these files from $REF:"
(cd "$OUT" && find . -type f | sort)

npx wrangler login
npx wrangler pages project list | grep -q '│ wonderowl ' ||
  npx wrangler pages project create wonderowl --production-branch main || { npx wrangler logout; exit 1; }
npx wrangler pages deploy "$OUT" --project-name wonderowl --branch main --commit-dirty=true || { npx wrangler logout; exit 1; }
npx wrangler logout
rm -rf "$OUT"
echo
echo "Deployed and signed out."
