# Soundscapes


`forge_soundscape` plays layers; the app gives it the files on the device
and the catalog's layers.

- A theme is a set of layers with volumes. The user adds or removes any
  layer and balances it; the result is saved as a mix on the device.
- A loop layer has two or three takes of about 30 seconds and crossfades
  between them at random, so no cycle is heard. A scatter layer plays one
  of many one-shots at random intervals, volumes and pans, never the same
  one twice running.
- The layers and themes are the catalog's (`content/sounds.json`,
  published as `sounds/catalog.json`), growing monthly: a theme or layer
  it does not list does not exist. Every layer belongs to one theme:
  its ring's layers, with their volumes, and its `inactive` own layers,
  off by default (AS6′; a catalog's `others` is ignored). `main` names
  the main theme, Night garden, onboarding's music bed and the first
  mix. A layer's and a theme's `name` is English; its optional `l10n`
  (`{"de": "…"}`) names it in the app's other languages, read in the
  app's language now and English where it has none, so a catalog
  published before `l10n` still reads. Loops are 44.1 kHz stereo OGG of about 27-28 s, scatter shots
  mono.
- The timer (15, 30, 45, 60 minutes, or all night) ends in a 30-second
  fade. Playback continues with the phone locked.
  On Android it runs under a foreground service started while the app is
  visible: the night's microphone service, or a media playback service
  when sounds play without capture; Android 17 silences background
  audio otherwise.
- `flutter_soloud` 5.5.x has gapless loops, many voices and busses. It
  never sets the iOS audio session, so it plays inside the capture's
  session.
- Loops are OGG or FLAC: MP3 and AAC pad their ends and break a gapless
  loop.
- The content is a batch with its own procedure, the app's
  `workflow/sounds.md`, written with feature 13: prompts per layer,
  generation with the loop option, loudness matched across layers,
  trimming, the manifest. An ElevenLabs call makes 0.5 to 30 seconds, with
  a `loop` option, at 10 credits a second as measured
  (`workflow/sounds.md` › Licence and plan). Commercial use needs the Starter plan or
  above; sounds made during a paid subscription keep their commercial
  licence after it ends, sounds made outside one or with Beta features
  cannot be used commercially.
- `CatalogSoundLibrary` reads the catalog once a run through
  `forge_remote_assets` (its kept copy at once, refreshed behind), so
  everything a run plays is a file it names. A layer is on the device
  once all its files are; the engine gets their absolute paths, so
  playback never needs the network once started. Storage's retry times
  stay as they are (clip restore shares them); a download instead fails
  once no byte has landed for 20 s in any of the library's downloads,
  so time queued behind others does not count, and the catalog's first
  read once it has not come in 20 s (`CatalogSoundLibrary.stall`). The
  settle's downloads share the queue with the person's, first come
  first served (`forge_remote_assets` has no priority).
- A catalog update never leaves a mix that played offline without its
  files: `forge_remote_assets` refreshes the kept catalog behind, so a
  run may read a newer one than the one the device settled on (the
  `settings` row `soundCatalog`, with the one played before it). The
  run then plays the settled one and deletes nothing, while `SoundLibraryFollower`, once a user is signed
  in and again each time the device connects until it succeeds,
  downloads the main theme, the saved mix and My mix as the newer
  catalog knows them (`UpdateSoundLibrary`) and settles on it, deleting
  only what neither names. A newer catalog under which all of that is
  on the device already (only names changed, say) is settled on and
  played by the launch that reads it. The next launch plays the newer one, so a
  new month's themes show one launch after its catalog is first seen,
  unless a mix saved since (or brought by the backup) lacks its files
  under it and has them under the one played before: that one plays
  again and the newer one is settled on anew. Only a launch whose
  played catalog is the one read, with the saved mixes' files there or
  missing under both, deletes what it no longer names. A kept catalog
  this version cannot read leaves the settled one playing, with nothing
  newer and nothing deleted; a settled one that cannot be read leaves
  the run settling and deleting nothing.
- A catalog entry this app cannot read (a newer `kind`, a bad file) is
  left out with any theme whose ring needs it; the catalog fails only
  without its main theme. A loop may have a single take.
- A theme or layer not on the device is downloaded when picked: a theme
  chip shows a download glyph and fills as its files land while the
  current theme plays on, then switches (DL3 A, DL3t B, DL4); the newest
  pick wins the switch, an earlier download still lands. A floating orb
  dragged in waits in the ring with an arc and joins as it lands (DL5
  C). A failure says "Could not download <name>." with Try again and
  leaves the mix as it was (DL6 A). A download stops when the page's
  mixer goes, unless another waits on it. Waiting layers count towards
  the 9; one landing in a mix that filled meanwhile springs back out,
  felt as a full mix's tap. Nothing in Settings (DL7 A).
- Playing a mix with files missing (a saved mix at launch, Night setup,
  Sleep mode) downloads them first, the play control busy meanwhile; a
  failure is the same snackbar for the mix's theme. What plays is the
  mix shown once its files are there: an edit or a theme picked
  meanwhile that needs a file the download lacks starts it again for
  that mix, one that needs none more lets it go on, one play starts at
  a time and an edit during it follows once it has, and closing the
  mixer cancels it all, playing nothing.
- The Sounds tab shows the mix in the ring and, floating, the theme's
  own layers not in it, then All sounds (AS1 A): a sheet of the whole
  library by theme, the open theme first, then the chips' order (AS2
  A). A tap adds a layer at 0.5, a second takes it out, the sheet stays
  open (AS3 A); a full mix (9) says so and dims the rest (AS4 A). A
  layer dragged in starts at 0.5; a pinch keeps 0.1 to 1. First mix and
  Night setup's sheet use the same orbs, All sounds included.
- A layer's level (SL1 A, SL2 A, SL3 B, SL4 A): a tap on a playing ring
  orb selects it and opens the level bar at the bottom of the mixer's
  orbs box, over the orbs, which keep their size (the owner,
  2026-12-09); in a host that scales the orbs down it covers what sits
  lowest while it is open. Its slider sets
  10-100 % at once, saved as a pinch is. A tap on the selected orb or on
  empty space, the layer leaving the ring or another theme clears it; a
  swipe over empty space does not. The selection is the mixer's own,
  never stored. A pinch anywhere in the orbs box, beside the scaled-down
  orbs included, sets the selected layer, else the ring layer nearest
  the fingers; the volume moves 0.95 per doubling of the fingers' spread
  (`SoundOrbs.pinchVolume`), so one comfortable pinch spans the range.
  Taps are told from the gesture's end (one finger that travelled under
  the touch slop), so the drag and the pinch still start at once. No
  level for the whole mix: the phone's volume sets it.
- A scatter layer's frequency (FQ1 A, FQ2 C, FQ3 A, owner, 2026-12-09):
  with a scatter sound selected the level bar grows a second row, "How
  often", with buttons 1 to 5, the current one filled; a loop's bar
  stays one row, and the bar grows upward without moving the ring;
  Night setup's sheet, whose orbs are small, keeps the row's height
  free under them. A
  tap sets it at once, heard and saved as a layer added is. A theme's
  mix and an added layer start at 3, the catalog's gaps; the gaps are
  multiplied by 2.5^((3 - n) / 2) (`SoundMixLayer.gapScale`: 2.5 at 1,
  1 at 3, 0.4 at 5), the shots still at random gaps on every step.
  Which layers are scatter comes from the catalog's `kind`
  (`SoundLayerInfo.scatter`). The frequency is part of the mix: every
  layer of the saved mix, My mix and its backup carries `frequency`,
  and one stored without it reads as 3.
- My mix (AS5 A): a mix holding another theme's layer
  (`SoundLibrary.isCustom`, never stored). Its chip comes first, picked,
  and the title reads My mix; the scene stays the starting theme's. A
  theme chip switches to that theme's own mix at once; My mix keeps the
  last custom mix, one tap away, even once the current mix is a
  theme's again. There is one My mix, saved as it changes (a volume
  once at rest), so its chip never shows what is not stored.
- The mix and the timer are the `soundscape` row of `settings`, its keys
  in order: Save mix stores the mix, a timer pick stores itself. It is
  backed up with the other synced settings (MX B, owner, 2026-12-08),
  as the document's own fields (`theme`, `layers`, `timerMinutes`,
  `myMix`) so `firestore.rules` checks them; a mix holds at most 9
  layers (`SoundMix.maxLayers`). A request evaluates at most 1000
  rules expressions and a mix with a different My mix checks 18
  layers, so each layer's check is kept short (`rules_test` writes that
  case). Save mix, and First mix's saves, store
  a custom mix as `myMix` too. Without a row the tab opens on the main
  theme with 45 minutes; a saved mix naming a layer the catalog no
  longer has is its theme's, and one whose theme is gone the main
  theme's.
- One `SoundscapeEngine` plays for the Sounds tab, the First mix step
  and onboarding's bed (`SoundscapePlayer`). Changes while playing go to
  the engine layer by layer, so they never restart the timer's fade. The
  Sounds tab's timer applies at play; the bed plays with none.
- The audio session: iOS `playback` while sounds play, given up to
  `soloAmbient` after; Android starts `forge_soundscape`'s
  `PlaybackService` ("Your sounds are playing", channel "Sounds") and
  stops it after. While a night records (or its state cannot be read)
  the session is the capture's and neither is touched; the night's
  microphone service keeps Android's sound alive.
- While sounds play during a night the capture holds segment cutting
  (`setSoundsMuted`, holder `#soundscape`): `NightSoundsHold` follows the
  player for the app's life, and `StartNight` sets the hold as a night
  starts with sounds already playing.
- Night setup's Sounds card (NS A) shows the mix's theme with its timer
  while the sounds play, Off otherwise; it opens the same mixer as a
  sheet that neither scrolls nor closes by a swipe, so the orbs take
  drags. Start does not start or stop the sounds: they are played from
  the sheet (Architect, 2026-12-08). Sleep mode's control (SM A) shows
  once the sounds played while it is open, so a night started without
  them does not offer them (Architect, 2026-12-08): pause, or play the
  mix again with the saved timer, and the minutes left or All night. The timer is a sheet of its five lengths (TP A).
- When the sounds play during a night is kept for that night's log in
  the settings row `nightSounds` (`{log, spans: [{from, to}]}`, an open
  span without `to`): `HoldNightSoundsWhilePlaying` opens a span as the
  sounds play in a running night and closes it as they stop. The night
  is kept with its spans cut to its times, an open one ending with it,
  in `nights.sounds_played`; a merged night keeps the phone's.
- A night's sounds played are backed up with it (SB B, owner,
  2026-12-08): the cloud night's `soundsPlayed`, a list of `{from, to}`
  left out when empty, so a night changed only by them is sent like any
  other change. A document without it reads as none, and a restored
  night takes the cloud's. A night keeps at most 8 spans
  (`Night.maxSoundsPlayed`, the most `firestore.rules` allows); past
  that the two closest join.
- The Sounds tab draws the mix's theme's own scene behind the ring
  (`ThemeScene`, TS A, without Puff), every theme of the catalog its
  own (SR A, NT A). A theme without
  a coded scene draws its catalog `scene` picture once downloaded
  (DL8 B), Night garden's until then. Night setup's mixer sheet and First mix keep their
  own backdrops. Storm flashes softly only while thunder is in the mix
  and playing. `forge_soundscape` does not tell when a rumble plays, so
  the flashes keep the thunder layer's pace instead (`StormFlashes`: the
  first 3 to 20 s in, then 20 to 60 s apart).
- First mix (onboarding): the same mixer, opened on the saved mix;
  every change is heard at once and saved, a volume after 0.4 s at rest,
  so the bed and the Sounds tab follow it.
