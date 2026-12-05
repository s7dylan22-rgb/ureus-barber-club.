#!/usr/bin/env bash
set -euo pipefail

# Reassemble the compressed source package uploaded in numbered chunks.
cat deploy-package/part*.b64 | base64 --decode > /tmp/aureus-barber-club.zip
unzip -q /tmp/aureus-barber-club.zip -d .
cd aureus-barber-club
npm install --no-audit --no-fund
npm run build
