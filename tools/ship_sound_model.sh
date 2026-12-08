#!/usr/bin/env bash
# Ships a Training run's candidate sound model, once the owner has approved
# its report: the `.mlmodel` goes to the project's Storage `models/`, and
# Remote Config's `sound_model` names it for iOS (forge_remote_model's
# {"id","path","sha256"}). The training bucket keeps a copy as the live
# model (`live/`), which the next run compares against.
#
#   tools/ship_sound_model.sh dev|prod <run id>
#
# <run id> is the Training workflow run (`gh run list --workflow
# training.yml`); it refuses a candidate that did not beat the live model.
# Dev first; prod only at release. Runs with the owner's Firebase CLI login
# (the forge's tools/google_token.sh) and gh; never gcloud.
set -euo pipefail

env="${1:?Usage: tools/ship_sound_model.sh dev|prod <run id>}"
run="${2:?Usage: tools/ship_sound_model.sh dev|prod <run id>}"
case "$env" in dev | prod) ;; *) echo "dev or prod" >&2; exit 2 ;; esac
project="goodnight-$env"
repo="yigit-cuhadar/good_night"
forge="$(cd "$(dirname "$0")/../../.." && pwd)"
token="$("$forge/tools/google_token.sh")"
dir="$(mktemp -d)"
trap 'rm -rf "$dir"' EXIT

gh run download "$run" --repo "$repo" --name "sound-model-$env" --dir "$dir"
read -r id file sha beats < <(python3 -c '
import json, sys
r = json.load(open(sys.argv[1]))
c = r["candidate"]
print(c["id"], c["file"], c["sha256"], "yes" if r["beats"] else "no")
' "$dir/report.json")
[ "$beats" = yes ] || { echo "$id did not beat the live model: not shipped." >&2; exit 1; }
[ "$(shasum -a 256 "$dir/$file" | cut -d' ' -f1)" = "$sha" ] ||
  { echo "$file does not match the report's SHA-256." >&2; exit 1; }

upload() { # bucket object file
  curl -sS --fail-with-body -o /dev/null -X POST \
    "https://storage.googleapis.com/upload/storage/v1/b/$1/o?uploadType=media&name=$(
      python3 -c 'import sys, urllib.parse; print(urllib.parse.quote(sys.argv[1], safe=""))' "$2")" \
    -H "Authorization: Bearer $token" -H "X-Goog-User-Project: $project" \
    -H "Content-Type: application/octet-stream" --data-binary "@$3"
}

echo "== gs://$project.firebasestorage.app/models/$file"
upload "$project.firebasestorage.app" "models/$file" "$dir/$file"

echo "== The training bucket's live model"
upload "$project-training" "live/$file" "$dir/$file"
python3 -c 'import json, sys; print(json.dumps({"id": sys.argv[1], "object": "live/" + sys.argv[2], "sha256": sys.argv[3]}))' \
  "$id" "$file" "$sha" >"$dir/release.json"
upload "$project-training" "live/release.json" "$dir/release.json"

echo "== Remote Config sound_model (iOS)"
config="https://firebaseremoteconfig.googleapis.com/v1/projects/$project/remoteConfig"
etag="$(curl -sS --fail-with-body -D "$dir/headers" -o "$dir/template.json" "$config" \
  -H "Authorization: Bearer $token" -H "X-Goog-User-Project: $project" &&
  sed -n 's/^[Ee][Tt]ag: *//p' "$dir/headers" | tr -d '\r')"
python3 - "$dir/template.json" "$id" "models/$file" "$sha" <<'PY'
import json, sys

path, model_id, model_path, sha = sys.argv[1:]
template = json.load(open(path))
template.pop("version", None)
conditions = template.setdefault("conditions", [])
if not any(c["name"] == "ios" for c in conditions):
    conditions.insert(0, {"name": "ios", "expression": "device.os == 'ios'"})
parameter = template.setdefault("parameters", {}).setdefault(
    "sound_model", {"defaultValue": {"value": ""}, "valueType": "STRING"}
)
value = json.dumps({"id": model_id, "path": model_path, "sha256": sha}, separators=(",", ":"))
parameter.setdefault("conditionalValues", {})["ios"] = {"value": value}
json.dump(template, open(path, "w"))
PY
curl -sS --fail-with-body -o /dev/null -X PUT "$config" \
  -H "Authorization: Bearer $token" -H "X-Goog-User-Project: $project" \
  -H "Content-Type: application/json; UTF-8" -H "If-Match: $etag" \
  --data-binary "@$dir/template.json"
echo "Shipped $id to $project: phones fetch it within 12 hours."
