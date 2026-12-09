# Sounds

How GoodNight's sound library and alarm tones are made and published.
Every step is `tools/make_sounds.py` (its usage opens the file); the
catalog it reads is `content/sounds.json`. Nothing it makes enters git:
the app downloads the library from Firebase Storage (`sounds/`).

## The catalog

`content/sounds.json` holds:

- `layers`: each with its `id`, `name`, `kind` (`loop` or `scatter`),
  the monthly `batch` it is made in, and either a `prompt` with its
  `suffix` or `synth: true` (white, pink and brown noise, made free by
  `tools/synth_sounds.py`). A loop has 3 takes of 30 s; a scatter layer
  has `takes` shots of `seconds` each and its `minGapSeconds` and
  `maxGapSeconds`.
- `themes`: `layers` (the ring, with volumes) and `others` (up to six
  layers of other themes that suit it); `main` is the theme onboarding
  plays, downloaded before onboarding.
- `alarmTones`: one 25 s candidate each.
- `suffixes`: the ending shared by every prompt of a sort (an ambience
  asks for nothing that begins or ends within the clip; every prompt
  asks for no voices and no sudden peaks).

An id never changes once published: saved mixes name layers by id. A
replaced take keeps its layer's id and gets a new file.

## Licence and plan

- Everything is made with the Sound Effects API; the Music API is not
  used (its terms forbid a music library and interactive use). The
  owner proceeds on the reading that layers played inside the app's
  mixer are sounds "incorporated into an application" under the Sound
  Effects terms, without written confirmation from ElevenLabs.
- The Starter plan: 30,000 credits a month (750 s at 40 credits a
  second), unused credits roll over up to two months, 4 calls at once,
  no MP3 at 192 kbps, no 44.1 kHz WAV. Generate only while subscribed:
  sounds made during a paid subscription keep their commercial licence.
- The key is `ELEVENLABS_API_KEY` (the forge's `tools/secret.sh set`);
  the tool reads it itself and never prints it.

## A month's batch

1. **Plan**: `python3 tools/make_sounds.py plan --batch N` lists every
   call and prints the batch's seconds and credits, and what one redone
   take costs. It refuses a batch above `--budget` (default 30000)
   unless `--over-budget`; a batch that does not fit goes to the owner,
   not cut.
2. **Generate**: `generate --batch N` calls the API 4 at a time with
   retries, and synthesizes the noise layers. Loops ask model v2 with
   `loop: true` for `wav_48000`, then `pcm_48000`, then `mp3_44100_128`;
   shots and tones ask v3, then v2, in the same formats. Each call is in
   `ledger.json` (prompt, model, the format it got, seconds, credits).
   A file already in the cache is never asked for again.
3. **Finish**: `finish --batch N` decodes each take and:
   - a loop: our own seam, never the API's `loop`: the tail is
     crossfaded into the head over 2 s at the offset (within 1 s) that
     best matches, equal-power for unrelated sound and equal-gain for
     matching sound, so the file loops sample-exactly; resampled as one
     period to 44.1 kHz; stereo kept only when L and R differ; −24 LUFS
     integrated with true peaks under −3 dBFS.
   - a shot: mono 44.1 kHz, silence cut before the attack and after the
     release, a 50 ms fade to zero, true peak −6 dBFS.
   - an alarm tone: mono 44.1 kHz 16-bit WAV under 29 s (the iOS
     notification limit), a short fade in and a 1.5 s fade out (the alarm
     loops it), true peak −1 dBFS.
   Loops and shots are OGG Vorbis (quality 0.5). `metrics.json` holds
   each candidate's seam score (the jump across the wrap, and how unusual
   its spectrum is against every other point of the take; above 1
   fails), whether the decoded file kept every sample, LUFS, RMS, peak,
   crest and stereo width. The rates and channels are one setting per
   kind at the top of the tool.
4. **Audition**: `audition` opens `design/sound_audition.html` from a
   local server: every candidate with Play, Loop (the file looped
   gaplessly), Seam (looped from 4 s before the end), its metrics and a
   keep box; each theme plays its ring at the catalog's volumes. Save
   writes `picks.json`. The page prints the `generate --redo` line for
   every rejected take; redo, finish and audition again until every take
   of a layer is kept.
5. **Pick**: `pick` (or `pick --auto`, every take that passed) builds
   `release/sounds/` in the cache: each file named with a short hash of
   its content (`roof_rain_1.3f9a2c.ogg`), and `catalog.json` with
   `version`, `main`, `layers` (files with path, bytes and SHA-256),
   `themes` and `alarmTones`. Only layers with all their takes, themes
   whose ring layers are all there and offers among those are in it;
   layers released before stay. Without the main theme nothing is
   written.
6. **Publish to dev**: `publish --project goodnight-dev --dry-run`, then
   without `--dry-run`. It uploads the files Storage does not have yet
   (immutable, cached a year), then `sounds/catalog.json` last with the
   next version. It uses the Firebase CLI's login (the forge's
   `tools/google_token.sh`), never gcloud.
7. **Check** on the iPhone against dev: each new theme at the bed's
   volume, no layer jumping out, no seam heard over five minutes, no
   shot repeating back to back.
8. **Publish to prod**: `publish --project goodnight-prod`.

## The cache

`~/Library/Caches/good_night_sounds/`: `raw/`, `finished/`,
`metrics.json`, `picks.json`, `ledger.json` and `release/`. Losing it
loses the raw takes, not the library: Storage keeps every published
file. A finished file is not encoded again unless `finish --force`
(Vorbis gives each encode a new hash, so a new name).

## Tests

`cd tools && python3 -m unittest test_make_sounds`: loudness, the seam
on noise and on tones, shot trimming, the batch's credits and the
release. CI does not run them; run them after changing the tool.
