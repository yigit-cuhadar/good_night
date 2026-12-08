#!/usr/bin/env bash
# Ships a dev Training run's candidate sound model, once the owner has
# approved its report: the `.mlmodel` goes to the project's Storage
# `models/`, then Remote Config's `sound_model` names it for iOS
# (forge_remote_model's {"id","path","sha256"}), and only then the
# training bucket keeps a copy as the live model (`live/`), which the next
# run compares against.
#
#   tools/ship_sound_model.sh dev|prod <dev run id>
#
# <dev run id> is a Training workflow run on dev (`gh run list --workflow
# training.yml`): a scheduled or dispatched run of this repo's main that
# succeeded. Its candidate must have beaten the live model it was compared
# with. For dev, that live model must still be dev's live one, so a model
# compared against an older release cannot ship. For prod, the run's
# candidate must be dev's live model (shipped to dev first): prod has no
# gold set before release, so prod ships what the owner approved on dev
# (SPEC › Feature notes › Training store). Runs with the owner's Firebase
# CLI login (the forge's tools/google_token.sh) and gh; never gcloud.
set -euo pipefail

usage="Usage: tools/ship_sound_model.sh dev|prod <dev run id>"
env="${1:?$usage}"
run="${2:?$usage}"
case "$env" in dev | prod) ;; *) echo "dev or prod" >&2; exit 2 ;; esac
[[ "$run" =~ ^[0-9]+$ ]] || { echo "$usage" >&2; exit 2; }
project="goodnight-$env"
repo="yigit-cuhadar/good_night"
root="$(cd "$(dirname "$0")/.." && pwd)"
forge="$(cd "$root/../.." && pwd)"
builtin="$(python3 -c 'import json, sys; print(json.load(open(sys.argv[1]))["builtin"])' \
  "$root/training/config.json")"
token="$("$forge/tools/google_token.sh")"
dir="$(mktemp -d)"
trap 'rm -rf "$dir"' EXIT

echo "== Run $run"
gh api "repos/$repo/actions/runs/$run" >"$dir/run.json"
python3 - "$dir/run.json" "$repo" <<'PY'
import json, sys

run, repo = json.load(open(sys.argv[1])), sys.argv[2]
checks = {
    "is the Training workflow": run.get("path") == ".github/workflows/training.yml",
    "was scheduled or dispatched": run.get("event") in ("schedule", "workflow_dispatch"),
    "ran on main": run.get("head_branch") == "main",
    "ran in this repo, not a fork": (run.get("repository") or {}).get("full_name") == repo
    and (run.get("head_repository") or {}).get("full_name") == repo,
    "succeeded": run.get("status") == "completed" and run.get("conclusion") == "success",
}
failed = [name for name, ok in checks.items() if not ok]
if failed:
    sys.exit("Not a shippable Training run; it fails: " + ", ".join(failed) + ".")
PY
gh run download "$run" --repo "$repo" --name sound-model-dev --dir "$dir/artifact"

echo "== Dev's live model"
status="$(curl -sS -o "$dir/dev-live.json" -w '%{http_code}' \
  "https://storage.googleapis.com/storage/v1/b/goodnight-dev-training/o/live%2Frelease.json?alt=media" \
  -H "Authorization: Bearer $token" -H "X-Goog-User-Project: goodnight-dev")"
case "$status" in
  200) ;;
  404) rm -f "$dir/dev-live.json" ;; # none shipped: the built-in one
  *) echo "Cloud Storage answered $status reading dev's live/release.json" >&2; exit 1 ;;
esac

cat >"$dir/candidate.py" <<'PY'
import json, os, re, sys

report_path, live_path, env, builtin = sys.argv[1:]
report = json.load(open(report_path))
if report.get("candidate") is None:
    sys.exit(f"The run made no model: {report.get('reason')}.")
candidate, compared = report["candidate"], report["live"]["id"]
model_id, file, sha = candidate["id"], candidate["file"], candidate["sha256"]
plain = re.compile(r"[A-Za-z0-9][A-Za-z0-9._-]*")
if not (isinstance(model_id, str) and plain.fullmatch(model_id)):
    sys.exit("The report's model id is not a plain name.")
if not (isinstance(file, str) and plain.fullmatch(file) and ".." not in file
        and file.endswith(".mlmodel")):
    sys.exit("The report's file is not a plain .mlmodel file name.")
if not (isinstance(sha, str) and re.fullmatch(r"[0-9a-f]{64}", sha)):
    sys.exit("The report's SHA-256 is not one.")
if report.get("beats") is not True:
    sys.exit(f"{model_id} did not beat the live model: not shipped.")
live = json.load(open(live_path)) if os.path.exists(live_path) else {"id": builtin}
if env == "dev" and compared != live["id"]:
    sys.exit(f"{model_id} was compared with {compared}, but dev's live model is {live['id']}.")
if env == "prod" and (live["id"] != model_id or live.get("sha256") != sha):
    sys.exit(f"{model_id} is not dev's live model ({live['id']}): ship it to dev first.")
print(model_id, file, sha)
PY
fields="$(python3 "$dir/candidate.py" "$dir/artifact/report.json" "$dir/dev-live.json" "$env" "$builtin")"
read -r id file sha <<<"$fields"
[ "$(shasum -a 256 "$dir/artifact/$file" | cut -d' ' -f1)" = "$sha" ] ||
  { echo "$file does not match the report's SHA-256." >&2; exit 1; }

upload() { # bucket object file
  curl -sS --fail-with-body -o /dev/null -X POST \
    "https://storage.googleapis.com/upload/storage/v1/b/$1/o?uploadType=media&name=$(
      python3 -c 'import sys, urllib.parse; print(urllib.parse.quote(sys.argv[1], safe=""))' "$2")" \
    -H "Authorization: Bearer $token" -H "X-Goog-User-Project: $project" \
    -H "Content-Type: application/octet-stream" --data-binary "@$3"
}

echo "== gs://$project.firebasestorage.app/models/$file"
upload "$project.firebasestorage.app" "models/$file" "$dir/artifact/$file"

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

# Only once phones are told: the next run compares against what they run.
echo "== The training bucket's live model"
upload "$project-training" "live/$file" "$dir/artifact/$file"
python3 -c 'import json, sys; print(json.dumps({"id": sys.argv[1], "object": "live/" + sys.argv[2], "sha256": sys.argv[3]}))' \
  "$id" "$file" "$sha" >"$dir/release.json"
upload "$project-training" "live/release.json" "$dir/release.json"
echo "Shipped $id to $project: phones fetch it within 12 hours."
