#!/usr/bin/env bash
# Builds the admin panel (lib/main_admin.dart) for the web and deploys it to
# the project's Firebase Hosting target `admin`: goodnight-dev.web.app on
# dev, goodnight-admin.web.app on prod (whose default site is kept for the
# legal pages).
set -euo pipefail

usage() {
  cat >&2 <<'USAGE'
Usage: tools/deploy_admin.sh <dev|prod>

dev builds in profile mode, which uses the dev Firebase project; prod builds
in release mode, which uses prod. Needs the Firebase CLI signed in to an
account with access. Grant the admin claim with the forge's
tools/set_admin.sh.
USAGE
  exit 2
}

[[ $# -eq 1 ]] || usage
case $1 in
  dev) project=goodnight-dev mode=--profile ;;
  prod) project=goodnight-prod mode=--release ;;
  *) usage ;;
esac

cd "$(dirname "$0")/.."
flutter build web -t lib/main_admin.dart "$mode"
firebase deploy --only hosting:admin --project "$project"
