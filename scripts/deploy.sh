#!/usr/bin/env bash
# Builds index.html and deploys it to production (https://deepocean.controlapps.ar) on Vercel.
# Needs $VERCEL_TOKEN in the environment and a gitignored `.deploy-ids` file next to the repo root with:
#   VERCEL_PROJECT_ID=prj_...
#   VERCEL_ORG_ID=...
set -euo pipefail
cd "$(dirname "$0")/.."
source .deploy-ids
(cd source && npm install --silent && npm run build)
tmp=$(mktemp -d)
mkdir "$tmp/.vercel"
cp index.html LICENSE "$tmp/"
printf '{"projectId":"%s","orgId":"%s"}' "$VERCEL_PROJECT_ID" "$VERCEL_ORG_ID" > "$tmp/.vercel/project.json"
(cd "$tmp" && npx -y vercel@latest deploy --prod --yes --token "$VERCEL_TOKEN" | grep -E "readyState|Production URL")
rm -rf "$tmp"
