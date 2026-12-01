#!/usr/bin/env bash
# Cloudflare Pages build: nitro build, then bundle the server into _worker.js.
set -euo pipefail
pnpm build
cd apps/web/.output/server
node -e "const fs=require('fs');const j=JSON.parse(fs.readFileSync('wrangler.json','utf8'));delete j.no_bundle;delete j.rules;delete j.assets;j.name='mynd-mail-v2';fs.writeFileSync('wrangler.bundle.json',JSON.stringify(j,null,2))"
npx --yes wrangler@latest deploy --config wrangler.bundle.json --dry-run --outdir /tmp/cf-bundle
cp /tmp/cf-bundle/index.js ../public/_worker.js
echo "cloudflare build done"
