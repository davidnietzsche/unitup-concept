#!/bin/bash
# Publish the UnitUp concept page (index.html only, not audit/) as a Cloudflare Worker with static assets.
# Live at https://unitup-concept.bobwork-ai.workers.dev (account c8e52c…, token ~/keys/cloudflare.token).
#
# Always deploys from a fresh temp folder with its own wrangler.jsonc. Never run wrangler from ~:
# on 2026-12-02 a `wrangler pages project create` run from ~ auto-wrote ~/wrangler.jsonc and published
# an unrelated home folder. preview_urls stays false so old versions can't be reached by version URL.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT
mkdir "$out/public"
cp "$here/index.html" "$out/public/index.html"
# Keep the concept out of search results so it can't be confused with unitup.my
printf '/*\n  X-Robots-Tag: noindex, nofollow\n' > "$out/public/_headers"
cat > "$out/wrangler.jsonc" <<'JSON'
{
  "name": "unitup-concept",
  "compatibility_date": "2026-12-01",
  "assets": { "directory": "./public" },
  "workers_dev": true,
  "preview_urls": false
}
JSON

export CLOUDFLARE_API_TOKEN="$(cat "$HOME/keys/cloudflare.token")"
CLOUDFLARE_ACCOUNT_ID="$(curl -s -H "Authorization: Bearer $CLOUDFLARE_API_TOKEN" \
  "https://api.cloudflare.com/client/v4/accounts?per_page=50" \
  | python3 -c "import json,sys;print(next(a['id'] for a in json.load(sys.stdin)['result'] if a['id'].startswith('c8e52c')))")"
export CLOUDFLARE_ACCOUNT_ID

cd "$out"
npx -y wrangler@4 deploy --config "$out/wrangler.jsonc"
