# Sounds

How GoodNight's sound library and alarm tones are made and published.
Every step is `tools/make_sounds.py` (its usage opens the file); the
catalog it reads is `content/sounds.json`. The library is not bundled:
the app downloads it from Firebase Storage (`sounds/`). The alarm tones
are bundled (`assets/alarm/`): an alarm must ring whether or not
anything was ever downloaded.

## The catalog

`content/sounds.json` holds:

- `layers`: each with its `id`, `name`, `kind` (`loop` or `scatter`),
  the monthly `batch` it is made in, and either a `prompt` with its
  `suffix` or `synth: true`. A generated loop has 3 takes of 30 s; a
  scatter layer has `takes` shots of `seconds` each and its
  `minGapSeconds` and `maxGapSeconds`. White, pink and brown noise are
  synthesized free by `tools/synth_sounds.py`, 2 takes each.
- `themes`: `layers` (the ring, with volumes), `inactive` (the
  theme's own layers that are off by default) and an optional `scene`: for a theme the app draws no scene for, the path of a still
  picture committed as `content/scenes/<theme>.png` or `.webp`, under
  600 KB. `main` is the theme onboarding plays, downloaded before
  onboarding. A theme's page floats only its own sounds, `layers` and
  `inactive`; every other sound is in the app's All sounds sheet,
  grouped by the theme that owns it. So every layer belongs to exactly
  one theme, in its ring or its inactive and not both: the tool refuses
  a catalog where one is in two themes or in none.
- `alarmTones`: one 25 s candidate each.
- `suffixes`: the ending shared by every prompt of a sort (an ambience
  asks for nothing that begins or ends within the clip; every prompt
  asks for no voices and no sudden peaks).

An id never changes once published: saved mixes name layers by id. A
replaced take keeps its layer's id and gets a new file.

The published `sounds/catalog.json` has `version`, `main`, `layers`
(`id`, `name`, `kind`, `files` of `{path, bytes, sha256}`, and the gaps
of a scatter layer) and `themes` (`id`, `name`, `layers`, `inactive`, and
`scene` as `{path, bytes, sha256}` when it has one).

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

## Before generating

The licence follows the plan in effect when a sound is generated, and
the free tier's output has none. So before its first call `generate`
reads the account (`GET /v1/user/subscription`), prints its tier,
credits left and reset date, and makes nothing when the tier is `free`
or the status is not `active`, or when the account has fewer credits
left than the run needs. No flag overrides it. Every ledger entry
records the tier it was made under, so the ledger proves each sound
came from a paid plan. `plan` prints the same line when the key is
there and works without it. The synthesized noise layers need no
account.

## A month's batch

1. **Plan**: `python3 tools/make_sounds.py plan --batch N` lists every
   call and prints the batch's seconds and credits, and what one redone
   take costs. It refuses when what this calendar month's ledger already
   spent plus what the batch still needs is above `--budget` (default
   30000), unless `--over-budget`; a batch that does not fit goes to the
   owner, not cut.
2. **Generate**: `generate --batch N` calls the API at most 4 at a time
   and synthesizes the noise layers, under the same budget check and
   only on a paid plan (Before generating).
   - Loops ask model v2 with `loop: true` for `wav_48000`, then
     `pcm_48000`, then `mp3_44100_128`, moving on when a format is
     refused; shots and tones ask v3, then v2, in those formats. The
     tool still makes every loop's seam itself (Finish).
   - A dropped connection, a timeout or a 429 or 5xx is tried again, up
     to 5 times; a 401 stops the run with the API's own message (an
     exhausted quota reads as that).
   - `ledger.json` records every attempt as it happens, before the file
     is saved: prompt, model, format, seconds, the plan's tier, `credits` for an answered
     call and `maybeCredits` for one that failed after it was sent and
     may have been billed. The budget counts both.
   - A file already in the cache is never asked for again.
     `generate --redo <layer>_<n>` deletes that take and makes it again.
3. **Finish**: `finish --batch N` decodes each take and:
   - a loop: the tail is crossfaded into the head over 2 s at the offset
     (within 1 s) that best matches, equal-power for unrelated sound and
     equal-gain for matching sound, so the file loops sample-exactly
     whatever the API's loop did; resampled as one period to 44.1 kHz;
     stereo kept only when L and R differ; −24 LUFS integrated.
   - a shot: mono 44.1 kHz, silence cut before the attack and after the
     release, a 50 ms fade to zero, true peak −6 dBFS. Under 0.15 s
     after trimming it fails as a glitch.
   - an alarm tone: mono 44.1 kHz 16-bit WAV under 29 s (iOS plays a
     notification sound only as WAV, CAF or AIFF under 30 s, and
     `forge_alarm` plays the tone with AVAudioPlayer, which reads no
     OGG), a short fade in and a 1.5 s fade out (the alarm loops it),
     true peak −1 dBFS.
   Loops and shots are OGG Vorbis (quality 0.5). The peak ceilings
   (loops −3 dBFS) hold for the decoded file: when Vorbis lifts a peak
   past one, the take is encoded again a little quieter. `metrics.json`
   holds each candidate's seam (the jump across the wrap, and how
   unusual its spectrum is against every other point of the take; above
   1 fails), whether the decoded file kept every sample, LUFS, RMS,
   peak, crest, stereo width and the raw file it came from. The rates
   and channels are one setting per kind at the top of the tool. A
   finished file is not encoded again unless `finish --force` (Vorbis
   gives each encode a new hash, so a new name).
4. **Audition**: `audition` opens `design/sound_audition.html` from a
   local server: every candidate with Play, Loop (the file looped
   gaplessly), Seam (looped from 4 s before the end), its metrics and a
   keep box; each theme plays its ring at the catalog's volumes. Save
   writes `picks.json`. The page prints the `generate --redo` line for
   every rejected take; redo, finish and audition again until every take
   of a layer is kept.
5. **Pick**: `pick` (or `pick --auto`, every take that passed) copies
   the alarm tones into `assets/alarm/<id>.wav` and builds
   `release/sounds/` in the cache: each file named with a short hash of
   its content (`roof_rain_1.3f9a2c.ogg`, `scenes/<theme>.<hash>.png`)
   and `catalog.json`. Only layers with all their takes and themes whose
   ring layers are all there are in it, each theme's `inactive` holding
   only the layers made so far (the rest come with their batch); layers
   released before stay. Without the main theme nothing is copied. The
   version moves only when the content changes.
6. **Publish to dev**: `publish --project goodnight-dev --dry-run`, then
   without `--dry-run`. It reads the live `sounds/catalog.json` first:
   its layers the local release lacks (a lost cache) are carried when
   their files are in Storage, and a layer (in a ring or inactive) or
   theme it has that the new catalog drops is refused unless `--remove`
   names the layer. It
   uploads the files Storage does not have yet (immutable, cached a
   year), then the catalog last with the next version after both the
   local and the live one, and records the version, the catalog's
   SHA-256 and the date in `content/sounds_published.json` (commit it).
   It uses the Firebase CLI's login (the forge's `tools/google_token.sh`),
   never gcloud.
7. **Check** on the iPhone against dev: each new theme at the bed's
   volume, no layer jumping out, no seam heard over five minutes, no
   shot repeating back to back; the alarm tones on the app's alarm.
8. **Publish to prod**: `publish --project goodnight-prod`. It refuses a
   catalog whose content differs from the one last published to dev.

## The cache

`~/Library/Caches/good_night_sounds/`: `raw/`, `finished/`,
`metrics.json`, `picks.json`, `ledger.json`, `published.json` and
`release/`. Losing it loses the raw takes and the month's ledger, not
the library: Storage keeps every published file, and publish carries
the live catalog's layers.

## Tests

`cd tools && python3 -m unittest test_make_sounds`: loudness, the seam
on noise and on tones, encoding under the peak, shot trimming, generate
against a mocked API (fallbacks, retries, the ledger, the budget,
redo), pick, publish against a fake Storage, scenes and the audition
server. CI does not run them; run them after changing the tool.
