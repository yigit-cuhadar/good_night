#!/usr/bin/env bash
# Fetches the free (SIL OFL) fonts compose.py sets the captions of the
# scripts Nunito lacks in, from Google Fonts' repository, into
# build/store/fonts/ (not committed; about 60 MB, most of it CJK).
#   tool/store/fonts.sh
# compose.py's SCRIPT_FONT names the family and files of each language.
set -euo pipefail
cd "$(dirname "$0")/../.."
dir=build/store/fonts
mkdir -p "$dir"
base=https://github.com/google/fonts/raw/main/ofl
files=(
  'notosans/NotoSans[wdth,wght].ttf'
  'baloobhaijaan2/BalooBhaijaan2[wght].ttf'
  'rubik/Rubik[wght].ttf'
  'baloo2/Baloo2[wght].ttf'
  'mitr/Mitr-Medium.ttf'
  'mitr/Mitr-SemiBold.ttf'
  'mplusrounded1c/MPLUSRounded1c-Medium.ttf'
  'mplusrounded1c/MPLUSRounded1c-ExtraBold.ttf'
  'notosanskr/NotoSansKR[wght].ttf'
  'notosanssc/NotoSansSC[wght].ttf'
  'notosanstc/NotoSansTC[wght].ttf'
)
for f in "${files[@]}"; do
  name=${f#*/}
  [[ -s "$dir/$name" ]] && continue
  url="$base/${f//[/%5B}"
  url=${url//]/%5D}
  url=${url//,/%2C}
  curl -fsSL "$url" -o "$dir/$name.part"
  # A TrueType font starts with 00 01 00 00; anything else is an error page.
  if [[ "$(head -c 4 "$dir/$name.part" | xxd -p)" != 00010000 ]]; then
    echo "not a font: $url" >&2
    rm -f "$dir/$name.part"
    exit 1
  fi
  mv "$dir/$name.part" "$dir/$name"
  echo "$dir/$name"
done
