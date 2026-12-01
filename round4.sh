#!/usr/bin/env bash
# Round 4: update the #47165, #47167, #47169 descriptions after the review fixes.
set -euo pipefail
R=TauCetiProject/TauCeti
for n in 47165 47167 47169; do
  gh api -X PATCH "repos/$R/pulls/$n" -F body=@round4/body-$n.md --jq .html_url
done
