#!/bin/bash
# APP_ID=<App Store Connect app id> tool/store/upload.sh [--dry-run] [--page <name>] <set>... | all
#
# Uploads the composed iPhone screenshots (store/screenshots/<set>/0[1-8]_*.png,
# 1320x2868) to every App Store locale that shows that set, with the forge's
# tools/asc_screenshots.py: on the app's editable version, or with --page on
# that custom product page ("Snoring", "Sleep sounds and white noise",
# "Smart alarm"), in the page's order from store/custom_product_pages.json.
# Each locale's set is replaced. A set is an app language or es-MX, fr-CA,
# pt-PT; en also goes to en-GB, en-AU, en-CA and the 11 store-only locales.
# --dry-run asks App Store Connect what would change and changes nothing.
# Both refuse pictures that are not as on origin's branch store-assets.
set -uo pipefail

ROOT=$(cd "$(dirname "$0")/../.." && pwd)
FORGE=$(cd "$ROOT/../.." && pwd)
APP_ID=${APP_ID:?set APP_ID to the App Store Connect app id (LOCAL.md)}
DISPLAY=APP_IPHONE_67 # 6.9" iPhone
ORDER="report wake clip sounds insights factors lock journal" # compose.py ORDER
ALL="en ar ca cs da de el es fi fr he hi hr hu id it ja ko ms nb nl pl pt ro ru sk sv th tr uk vi zh-Hans zh-Hant es-MX fr-CA pt-PT"

usage() { sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//' >&2; exit 2; }

locales_of() {
  case $1 in
    en) echo en-US en-GB en-AU en-CA bn-BD gu-IN kn-IN ml-IN mr-IN or-IN pa-IN sl-SI ta-IN te-IN ur-PK ;;
    ar) echo ar-SA ;;
    de) echo de-DE ;;
    es) echo es-ES ;;
    fr) echo fr-FR ;;
    nl) echo nl-NL ;;
    pt) echo pt-BR ;;
    nb) echo no ;;
    *) echo "$1" ;;
  esac
}

dry=() page=() order=$ORDER sets=()
while (($#)); do
  case $1 in
    --dry-run) dry=(--dry-run) ;;
    --page)
      shift
      (($#)) || usage
      page=(--page "$1")
      order=$(python3 - "$ROOT/store/custom_product_pages.json" "$1" <<'EOF'
import json, sys
pages = {p['name']: p for p in json.load(open(sys.argv[1]))['pages']}
if sys.argv[2] not in pages:
    sys.exit(f'no page {sys.argv[2]!r}: {", ".join(pages)}')
print(' '.join(pages[sys.argv[2]]['screenshots']))
EOF
) || exit 2
      ;;
    all) read -ra sets <<<"$ALL" ;;
    -*) usage ;;
    *) sets+=("$1") ;;
  esac
  shift
done
((${#sets[@]})) || usage

# In a plain folder git would answer for the app's repo around it.
pics=$ROOT/store/screenshots
refuse() { echo "store/screenshots $1 (workflow/store-screenshots.md, Where the pictures live)" >&2; exit 1; }
up=$(git -C "$pics" rev-parse --show-cdup 2>/dev/null) && [ -z "$up" ] &&
  [ "$(git -C "$pics" symbolic-ref -q --short HEAD)" = store-assets ] ||
  refuse "is not a worktree on branch store-assets: add it, or finish its rebase"
changed=$(git -C "$pics" status --porcelain --untracked-files=all) && [ -z "$changed" ] ||
  refuse "has changes: commit and push them, or restore the pictures"
git -C "$pics" fetch -q origin store-assets || refuse "could not be compared with origin: try again"
[ "$(git -C "$pics" rev-parse HEAD)" = "$(git -C "$pics" rev-parse FETCH_HEAD)" ] ||
  refuse "is not level with origin's store-assets: pull --ff-only, or push"

failed=()
for set in "${sets[@]}"; do
  shots=()
  for screen in $order; do
    shots+=("$(ls "$ROOT/store/screenshots/$set/"[0-9][0-9]_"$screen".png 2>/dev/null)")
  done
  if ((${#shots[@]} != 8)) || ! ls "${shots[@]}" >/dev/null 2>&1; then
    echo "$set: not the eight composed screenshots ($order)" >&2
    failed+=("$set")
    continue
  fi
  for locale in $(locales_of "$set"); do
    echo "$set → $locale${page:+ (${page[1]})}"
    # A dropped connection is tried again; the tool replaces the set, so a
    # second try leaves no duplicates.
    for try in 1 2 3; do
      python3 "$FORGE/tools/asc_screenshots.py" ${dry[@]+"${dry[@]}"} ${page[@]+"${page[@]}"} "$APP_ID" "$DISPLAY" "$locale" "${shots[@]}" && break
      ((try == 3)) && { failed+=("$locale"); break; }
      sleep $((try * 20))
    done
  done
done
((${#failed[@]} == 0)) || { echo "Failed: ${failed[*]}" >&2; exit 1; }
