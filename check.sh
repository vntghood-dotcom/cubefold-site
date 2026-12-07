#!/usr/bin/env bash
# Checks the site before it is published: no placeholder ("{{") is left, and no page loads anything from another host
# (src= and href= with an absolute address; links to the privacy pages of Google, Firebase, Apple and GitHub are allowed, mailto: and tel: too).
# Ends with 1 at the first problem.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
pages=$(find . -name '*.html' -not -path './.git/*' | sort)
fail=0
if grep -n '{{' $pages style.css; then echo "FEHLER: Platzhalter gefunden" >&2; fail=1; fi
allowed='^(https://policies\.google\.com/|https://firebase\.google\.com/support/privacy$|https://www\.apple\.com/legal/privacy/|https://docs\.github\.com/site-policy/)'
for f in $pages; do
  # Every src (always) and every href of a <link> must be relative; <a href> may point to the allowed privacy pages.
  if grep -noE '<(script|img|iframe|link|source|video|audio)[^>]*(src|href)="(https?:)?//[^"]*"' "$f"; then echo "FEHLER: fremde Ressource in $f" >&2; fail=1; fi
  while IFS= read -r url; do
    [[ "$url" =~ $allowed ]] || { echo "FEHLER: Link auf fremden Host in $f: $url" >&2; fail=1; }
  done < <(grep -oE '<a [^>]*href="(https?:)?//[^"]*"' "$f" | sed -E 's/.*href="([^"]*)".*/\1/')
done
[[ $fail -eq 0 ]] && echo "PRUEFUNG bestanden: $(echo $pages | wc -w | tr -d ' ') Seiten, keine Platzhalter, keine fremden Ressourcen"
exit $fail
