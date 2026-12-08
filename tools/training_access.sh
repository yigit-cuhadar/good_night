#!/usr/bin/env bash
# Lets the Training workflow read one project's training bucket, keyless:
# a service account that may only view that bucket's objects, and a
# Workload Identity pool whose GitHub provider admits only the Training
# workflow of this repo's main branch to it; then sets the repo variables
# the workflow reads.
#
#   tools/training_access.sh dev|prod
#
# Runs with the owner's Firebase CLI login (the forge's tools/google_token.sh)
# and gh; never gcloud. Run again, it brings an existing provider and the
# account's policy to what is written here.
set -euo pipefail

env="${1:?Usage: tools/training_access.sh dev|prod}"
case "$env" in dev | prod) ;; *) echo "dev or prod" >&2; exit 2 ;; esac
project="goodnight-$env"
bucket="$project-training"
repo="yigit-cuhadar/good_night"
account="training-reader"
email="$account@$project.iam.gserviceaccount.com"
pool="github"
provider="good-night"
forge="$(cd "$(dirname "$0")/../../.." && pwd)"
token="$("$forge/tools/google_token.sh")"

call() { # method url [body]
  curl -sS --fail-with-body -X "$1" "$2" \
    -H "Authorization: Bearer $token" -H "X-Goog-User-Project: $project" \
    -H "Content-Type: application/json" ${3:+-d "$3"}
}
# Creates [url] unless it is there; its POST is [create] [body].
ensure() { # url create body
  if ! curl -sS --fail -o /dev/null "$1" \
    -H "Authorization: Bearer $token" -H "X-Goog-User-Project: $project"; then
    call POST "$2" "$3" >/dev/null
  fi
}
# Adds [member] to [role] in the IAM policy at [get] / [set], and takes
# [old] (when given) out of it.
grant() { # get set role member method [old]
  policy="$(call "$5" "$1" "$([ "$5" = POST ] && echo '{}')")"
  policy="$(python3 -c '
import json, sys
policy, role, member, method, old = json.loads(sys.argv[1]), *sys.argv[2:]
bindings = policy.setdefault("bindings", [])
binding = next((b for b in bindings if b["role"] == role and "condition" not in b), None)
if binding is None:
    bindings.append({"role": role, "members": [member]})
elif member not in binding["members"]:
    binding["members"].append(member)
for b in bindings:
    if old in b["members"]:
        b["members"].remove(old)
policy["bindings"] = [b for b in bindings if b["members"]]
print(json.dumps({"policy": policy} if method == "POST" else policy))
' "$policy" "$3" "$4" "$5" "${6:-}")"
  call "$([ "$5" = POST ] && echo POST || echo PUT)" "$2" "$policy" >/dev/null
}
wait_for() { # url: until the resource exists
  for _ in $(seq 30); do
    curl -sS --fail -o /dev/null "$1" -H "Authorization: Bearer $token" \
      -H "X-Goog-User-Project: $project" && return
    sleep 2
  done
  echo "Timed out waiting for $1" >&2
  exit 1
}

number="$(call GET "https://cloudresourcemanager.googleapis.com/v1/projects/$project" |
  python3 -c 'import json,sys; print(json.load(sys.stdin)["projectNumber"])')"

echo "== APIs"
operation="$(call POST "https://serviceusage.googleapis.com/v1/projects/$project/services:batchEnable" \
  '{"serviceIds":["iam.googleapis.com","iamcredentials.googleapis.com","sts.googleapis.com"]}' |
  python3 -c 'import json,sys; print(json.load(sys.stdin)["name"])')"
for _ in $(seq 60); do
  call GET "https://serviceusage.googleapis.com/v1/$operation" |
    python3 -c 'import json,sys; sys.exit(0 if json.load(sys.stdin).get("done") else 1)' && break
  sleep 2
done

echo "== Service account $email"
iam="https://iam.googleapis.com/v1/projects/$project"
ensure "$iam/serviceAccounts/$email" "$iam/serviceAccounts" \
  "{\"accountId\":\"$account\",\"serviceAccount\":{\"displayName\":\"Training job: reads $bucket\"}}"
wait_for "$iam/serviceAccounts/$email"

echo "== Object Viewer on gs://$bucket only"
grant "https://storage.googleapis.com/storage/v1/b/$bucket/iam" \
  "https://storage.googleapis.com/storage/v1/b/$bucket/iam" \
  roles/storage.objectViewer "serviceAccount:$email" GET

echo "== Workload Identity pool and provider"
pools="https://iam.googleapis.com/v1/projects/$project/locations/global/workloadIdentityPools"
ensure "$pools/$pool" "$pools?workloadIdentityPoolId=$pool" \
  '{"displayName":"GitHub Actions"}'
wait_for "$pools/$pool"
# Only this workflow file on main, in this repo by its id (a name can be
# taken again by another repo once this one is renamed or deleted).
repository_id="$(gh api "repos/$repo" --jq .id)"
workflow="$repo/.github/workflows/training.yml@refs/heads/main"
condition="assertion.repository_id == '$repository_id' && assertion.job_workflow_ref == '$workflow'"
body="$(python3 -c '
import json, sys
print(json.dumps({
    "displayName": "good_night Training",
    "oidc": {"issuerUri": "https://token.actions.githubusercontent.com"},
    "attributeMapping": {
        "google.subject": "assertion.sub",
        "attribute.repository_id": "assertion.repository_id",
    },
    "attributeCondition": sys.argv[1],
}))' "$condition")"
providers="$pools/$pool/providers"
if curl -sS --fail -o /dev/null "$providers/$provider" \
  -H "Authorization: Bearer $token" -H "X-Goog-User-Project: $project"; then
  call PATCH "$providers/$provider?updateMask=displayName,attributeCondition,attributeMapping" \
    "$body" >/dev/null
else
  call POST "$providers?workloadIdentityPoolProviderId=$provider" "$body" >/dev/null
fi
wait_for "$providers/$provider"

echo "== The Training workflow may act as $email"
principal="principalSet://iam.googleapis.com/projects/$number/locations/global/workloadIdentityPools/$pool/attribute.repository_id/$repository_id"
old="principalSet://iam.googleapis.com/projects/$number/locations/global/workloadIdentityPools/$pool/attribute.repository/$repo"
grant "$iam/serviceAccounts/$email:getIamPolicy" "$iam/serviceAccounts/$email:setIamPolicy" \
  roles/iam.workloadIdentityUser "$principal" POST "$old"

echo "== Repo variables"
upper="$(echo "$env" | tr '[:lower:]' '[:upper:]')"
gh variable set "TRAINING_WIF_PROVIDER_$upper" --repo "$repo" \
  --body "projects/$number/locations/global/workloadIdentityPools/$pool/providers/$provider"
gh variable set "TRAINING_SERVICE_ACCOUNT_$upper" --repo "$repo" --body "$email"
echo "Done: the Training workflow reads gs://$bucket."
