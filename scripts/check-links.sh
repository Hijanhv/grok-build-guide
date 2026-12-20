#!/usr/bin/env bash
# Checks every link in the Markdown files of this repo.
# Web links must answer with 2xx or 3xx. 403 and 429 count as a warning,
# because some sites block scripts but work in a browser.
# Relative links must point to a file or folder that exists.
set -uo pipefail
cd "$(dirname "$0")/.."

fail=0
warn=0
files=$(find . -name '*.md' -not -path './.git/*')

# Web links
urls=$(grep -ohE 'https?://[^ )>"`]+' $files | sed 's/[.,]$//' | sort -u)
for url in $urls; do
  case "$url" in
    *install.sh|*install.ps1|*mcp.sentry.dev*|*example.com*|*localhost*) continue ;;
  esac
  code=$(curl -s -o /dev/null -L -A 'Mozilla/5.0 (link-check)' --max-time 20 -w '%{http_code}' "$url")
  case "$code" in
    2*|3*) echo "ok    $code $url" ;;
    403|429) echo "warn  $code $url"; warn=$((warn+1)) ;;
    *) echo "FAIL  $code $url"; fail=$((fail+1)) ;;
  esac
done

# Relative links
for f in $files; do
  dir=$(dirname "$f")
  for link in $(grep -oE '\]\([^)#]+' "$f" | sed 's/^](//' | grep -vE '^(https?:|mailto:)'); do
    if [ ! -e "$dir/$link" ]; then
      echo "FAIL  missing $link (in $f)"
      fail=$((fail+1))
    fi
  done
done

echo
echo "$fail broken, $warn blocked-by-site warnings"
[ "$fail" -eq 0 ]
