#!/usr/bin/env bash
# Round 3: update the #47169 description after rebasing onto #46831.
set -euo pipefail
R=TauCetiProject/TauCeti
gh api -X PATCH "repos/$R/pulls/47169" -F body=@round3/body-47169.md --jq .html_url
