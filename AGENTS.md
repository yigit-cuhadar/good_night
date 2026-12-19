# good_night

Built with MobileAppForge. This repo is cloned at `apps/good_night` inside the
forge; follow the forge's `AGENTS.md`. Cloned alone (a cloud session), read
the forge's rules at the commit `pubspec.yaml` pins `forge_core` to:
`https://raw.githubusercontent.com/yigit-cuhadar/MobileAppForge/<ref>/AGENTS.md`,
and its `workflow/` files beside it.

- State of the app and what to do next: `SPEC.md`. How its features behave:
  `spec/`, one file per area.
- Signs in with email, and with Apple on iOS and macOS (the Runners'
  entitlements).
- Starts with Settings (from Home): Help & feedback (`forge_support`) and
  the analytics consent switch (`forge_account`). `firestore.rules` allows
  only their writes; a feature widens them.
- Settings also has Delete account (`forge_account`), through the
  `deleteAccount` callable.
- Cloud Functions: `forge_functions`' `deleteAccount` and
  `guestCleanupNightly`, configured in `functions/src/config.ts` (the
  Apple team and key ids are placeholders until filled; the key is the
  `APPLE_SIGN_IN_KEY` secret). Check: `cd functions && npm test`. Deploy:
  `firebase deploy --only functions --project <id>`.
- Run: `flutter run` (debug and profile use the dev Firebase project, release uses prod)
- Check before every commit: `dart format lib test && flutter analyze && flutter test`
- Strings: every one is a key in `lib/l10n/fragments/` (`workflow/l10n.md`);
  after changing one, `python3 tools/l10n_merge.py && flutter gen-l10n`.
- Widgetbook of the app's components: `cd widgetbook && dart run build_runner build -d && flutter run -d chrome`
- Sound model training (the forge's `forge_sound_training`): the Training
  workflow (`.github/workflows/training.yml`) runs on dev each Monday and
  by hand (`gh workflow run training.yml -f project=dev`); its config is
  `training/config.json`. Access once per project:
  `tools/training_access.sh dev|prod`. Ship an approved run:
  `tools/ship_sound_model.sh dev|prod <dev run id>`. Gold-set page: `spec/training-store.md`.
