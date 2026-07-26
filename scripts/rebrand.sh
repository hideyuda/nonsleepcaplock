#!/bin/zsh
# Rewrites upstream (fuji-mak/Capsomnia) branding to this fork's identity.
# Idempotent: safe to re-run after every `scripts/sync-upstream.sh`.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

# --- 1. rename paths that still carry the upstream name -----------------------
rename_path() {
  local from="$1" to="$2"
  [[ -e "$from" ]] || return 0
  [[ -e "$to" ]] && return 0
  if git ls-files --error-unmatch "$from" >/dev/null 2>&1 || [[ -d "$from" ]]; then
    git mv "$from" "$to" 2>/dev/null || /bin/mv "$from" "$to"
  else
    /bin/mv "$from" "$to"
  fi
}

rename_path Sources/Capsomnia Sources/NonSleepCapLock
rename_path Sources/NonSleepCapLock/CapsomniaApp.swift Sources/NonSleepCapLock/NonSleepCapLockApp.swift
rename_path Sources/CapsomniaPmsetHelper Sources/NonSleepCapLockPmsetHelper
rename_path Tests/CapsomniaTests Tests/NonSleepCapLockTests
rename_path resources/CapsomniaIcon.svg resources/NonSleepCapLockIcon.svg

# --- 2. rewrite text ---------------------------------------------------------
FILES=()
while IFS= read -r f; do
  case "$f" in
    # LICENSE and the credits templates name upstream on purpose.
    package-lock.json|scripts/rebrand.sh|scripts/sync-upstream.sh) continue ;;
    LICENSE|FORK.md|scripts/credits/*) continue ;;
  esac
  [[ -f "$f" ]] || continue
  /usr/bin/file --mime "$f" | /usr/bin/grep -q 'charset=binary' && continue
  FILES+=("$f")
done < <(git ls-files)

[[ ${#FILES[@]} -eq 0 ]] && exit 0

# Order matters: longer / more specific patterns first.
/usr/bin/sed -i '' \
  -e 's|https://fuji-maki\.me/|https://github.com/hideyuda|g' \
  -e 's|Taketo Fujimaki（藤巻雄飛）|hideyuda|g' \
  -e 's|Taketo Fujimaki|hideyuda|g' \
  -e 's|capsomnia\.com|nonsleepcaplock.sakuraai.co|g' \
  -e 's|CAPSOMNIA|NONSLEEPCAPLOCK|g' \
  -e 's|Capsomnia|NonSleepCapLock|g' \
  -e 's|capsomnia|nonsleepcaplock|g' \
  -e 's|fuji-mak|hideyuda|g' \
  -e 's|ZJZ8627852|TEAMID|g' \
  "${FILES[@]}"

# The repository slug is lowercase even though the app name is CamelCase.
/usr/bin/sed -i '' \
  -e 's|github\.com/hideyuda/NonSleepCapLock|github.com/hideyuda/nonsleepcaplock|g' \
  -e 's|github/actions/workflow/status/hideyuda/NonSleepCapLock|github/actions/workflow/status/hideyuda/nonsleepcaplock|g' \
  "${FILES[@]}"

# --- 3. drop the upstream author's promo / funding links ----------------------
/bin/rm -f .github/FUNDING.yml

# Google Search Console token belongs to the upstream author's property.
/bin/rm -f docs/googlee5de8ad27617297a.html
/usr/bin/sed -i '' '/googlee5de8ad27617297a\.html/d' .github/workflows/ci.yml

# Product Hunt badge: markdown <p align="center">…</p> wrapper and the HTML <div>…</div>.
/usr/bin/perl -0777 -i -pe '
  s{\n<p align="center">\s*\n\s*<a href="https://www\.producthunt\.com.*?</a>\s*\n</p>\n}{\n}gs;
  s{\n\s*<div class="mb-4 flex justify-center">\s*\n\s*<a\b[^>]*\n(?:[^\n]*\n)*?\s*href="https://www\.producthunt\.com.*?</div>\n}{\n}gs;
' README.md README.ja.md README.ko.md README.zh-Hans.md \
  docs/index.html docs/ja/index.html docs/ko/index.html docs/zh-hans/index.html

# Product Hunt assertions in the site test, tied to the upstream listing.
/usr/bin/perl -0777 -i -pe '
  s{^\s*assert\.ok\(html\.includes\(`aria-label="\$\{page\.productHuntAria\}"`\)\);\n}{}m;
  s{^\s*assert\.ok\(html\.includes\(`alt="\$\{page\.productHuntAlt\}"`\)\);\n}{}m;
  s{^\s*assert\.ok\((?:html|markdown)\.includes\("(?:top-post-badge\.svg\?)?post_id=1200286[^"]*"\)\);\n}{}mg;
  s{,\n\s*productHuntAria: "[^"]*",\n\s*productHuntAlt: "[^"]*"\n}{\n}g;
' Tests/site-language.test.mjs

# Upstream's own traffic numbers are not this fork's.
/usr/bin/perl -0777 -i -pe '
  s{<span class="hidden sm:inline"> · </span><span class="block sm:inline">2\.3M\+ views in Japan · 6,000\+ downloads</span>}{}g;
' docs/index.html docs/ja/index.html docs/ko/index.html docs/zh-hans/index.html

# --- 4. re-apply the upstream attribution section ----------------------------
# The sed pass above renames upstream out of the READMEs, so the credits section
# is stripped and restored verbatim from its template on every run.
for readme in README.md README.ja.md README.ko.md README.zh-Hans.md; do
  [[ -f "scripts/credits/$readme" ]] || continue
  heading="$(/usr/bin/head -n 1 "scripts/credits/$readme")"
  /usr/bin/perl -0777 -i -pe "s{\n\Q$heading\E\n.*\z}{\n}s" "$readme"
  /bin/cat "scripts/credits/$readme" >> "$readme"
done

echo "rebrand: rewrote ${#FILES[@]} tracked files"
