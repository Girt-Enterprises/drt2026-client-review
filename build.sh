#!/usr/bin/env bash
set -euo pipefail
unzip -q site.zip
printf 'User-agent: *\nAllow: /\n' > public/robots.txt
curl --fail --location --retry 3 --output /tmp/drt-media.zip https://github.com/Girt-Enterprises/drt2026-client-review/releases/download/review-v1/drt2026-media.zip
printf '%s  /tmp/drt-media.zip\n' fc542aa27c599ef03602c48b82724d2f1a288fc1e84853fbcd935b946faedecf | sha256sum --check -
unzip -q /tmp/drt-media.zip -d public/drt2026
rm /tmp/drt-media.zip
