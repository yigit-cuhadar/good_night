# Soundscapes

`forge_soundscape` plays layers; the app gives it the catalog's layers and the
files on the device. How a batch of sounds is made and published:
`workflow/sounds.md`.

## Mixes, loops and scatters

- A theme is a set of layers with volumes. The user adds, removes and balances
  layers, and the result is saved as a mix.
- A loop layer crossfades at random between its takes (one or more, about 30
  seconds), so no cycle is heard. A scatter layer plays one of many one-shots
  at random gaps, volumes and pans, never the same one twice running.
- Loops are OGG or FLAC: MP3 and AAC pad their ends and break a gapless loop.
- A mix holds at most 9 layers (`SoundMix.maxLayers`); layers still
  downloading count.
- The timer (15, 30, 45 or 60 minutes, or all night; 45 at first) ends in a
  30-second fade.

## The catalog

- The layers and themes are the catalog's (`content/sounds.json`, published as
  `sounds/catalog.json`): what it does not list does not exist. Every layer
  belongs to one theme, in its ring or in its `inactive` ones, which are off
  by default. `main` names the main theme, used by onboarding's music bed, the
  first mix and a device with no saved mix.
- Names are English, with an optional `l10n` per language; a missing one falls
  back to English.
- An entry this version cannot read (a newer `kind`, a bad file) is left out
  with any theme whose ring needs it. The catalog fails only without its main
  theme.

## Downloads

- `CatalogSoundLibrary` reads the catalog once a run through
  `forge_remote_assets`, so everything a run plays is a file it names.
  Playback never needs the network once started.
- A layer is on the device once all its files are. What is missing is
  downloaded when picked: the current theme plays on and then switches, the
  newest pick winning; a layer dragged in joins as it lands. A failure says
  "Could not download <name>." with Try again and leaves the mix as it was.
  One landing in a mix that filled meanwhile springs back out. A download
  stops when the page's mixer goes, unless another waits on it.
- Playing a mix with files missing (a saved mix at launch, Night setup, Sleep
  mode) downloads them first. What plays is the mix shown once its files are
  there: an edit meanwhile that needs a file the download lacks starts it
  again. One play starts at a time, and closing the mixer cancels it all,
  playing nothing.
- A download fails once no byte has landed for 20 s in any of the library's
  downloads, so time queued behind others does not count
  (`CatalogSoundLibrary.stall`). Storage's retry times stay as they are, as
  clip restore shares them.

## Catalog updates

A catalog update must never leave a mix that played offline without its files:

- `forge_remote_assets` refreshes the kept catalog behind, so a run may read a
  newer one than the one the device settled on (the `settings` row
  `soundCatalog`, with the one played before it). That run plays the settled
  one and deletes nothing. Meanwhile `SoundLibraryFollower`, once a user is
  signed in and again at each connection until it succeeds, downloads the main
  theme, the mix to open on and every named mix as the newer catalog knows
  them (`UpdateSoundLibrary`) and settles on it; named mixes that cannot be
  read settle nothing.
- So new themes show one launch after their catalog is first seen. A newer
  catalog whose needed files are all on the device already is settled on and
  played by the launch that reads it.
- If a mix saved since, or brought by the backup, lacks its files under the
  newer catalog and has them under the one played before, that one plays again
  and the newer one is settled on anew.
- Only a launch whose played catalog is the one read, with the saved mixes'
  (the mix to open on and the named ones) files there or missing under both,
  deletes what it no longer names.
- A kept catalog this version cannot read leaves the settled one playing and
  deletes nothing; a settled one that cannot be read leaves the run settling
  and deleting nothing.

## The mixer

- The Sounds tab, Night setup's sheet and First mix use the same orbs and All
  sounds, a sheet of the whole library by theme. A tap there adds a layer at
  0.5, a second takes it out; a full mix says so.
- A tap on a playing orb selects it and opens its level bar (10 to 100 %); the
  selection is never stored. A pinch anywhere in the orbs box sets the
  selected layer, else the one nearest the fingers (`SoundOrbs.pinchVolume`).
  Taps are told from the gesture's end, so drag and pinch still start at once.
  There is no level for the whole mix: the phone's volume sets it.
- The ring's orbs stand where the studio draws them while no orb's name
  touches the orb beside it as they float. Where one does (a two-line name
  over a loud neighbour), they stand further from the centre, by the least
  that keeps every name 2 px clear, never outside the dashed ring and
  never onto a floating orb (`SoundOrbsGeometry.ringSpreadFor`).
- A scatter layer also has a frequency, 1 to 5. A theme's mix and an added
  layer start at 3, the catalog's gaps; `SoundMixLayer.gapScale` scales them.
- The tab draws the mix's theme's own scene (`ThemeScene`); a theme without a
  coded one draws its catalog `scene` picture once downloaded, Night garden's
  until then. Storm flashes only while thunder is in the mix and playing:
  `forge_soundscape` does not tell when a rumble plays, so the flashes keep
  the layer's pace instead (`StormFlashes`).

## Named mixes and what is saved

- Save mix asks a name (trimmed, 1 to 24 characters, `NamedMix.nameOf`; one
  already used is allowed) and keeps the mix as a named mix, whose chip comes
  before the themes', newest first, and is picked. At most 20
  (`NamedMix.maxCount`): past that Save mix says so and asks nothing. The cap
  is Save mix's and Undo's; the backup may bring more.
- A named mix picked saves itself as it changes (a pinch once it rests), so
  Save mix hides, keeping its place. Its theme is the one it started from,
  whose scene it shows.
- A theme's mix edited and not saved stays under that theme's chip and name;
  picking any chip drops the edits.
- A long press on a named mix's chip offers Rename (the same dialog) and
  Delete, at once with Undo. The one open, deleted, falls back to its theme's
  own mix; Undo opens it again.
- Every mixer follows the table: a named mix saved, renamed or deleted
  elsewhere (another mixer, the backup) shows at once. The open one takes
  the new name, and the new mix unless an edit here is not written yet;
  deleted, it falls back as above. Either changes what plays and the mix to
  open on only in the mixer whose mix is the one playing.
  An edit writes over an existing row only, so a mix deleted elsewhere is
  never written back; only Undo and the backup insert one.
- The backup leaves alone a mix either side holds but cannot read, rather
  than take it as deleted.
- Onboarding's First mix shows only the themes and has no Save.
- The mix to open on, the chip picked (`named`, a named mix's id) and the
  timer are the `soundscape` row of `settings`, kept on every change by every
  mixer, so the music bed, Night setup and a launch open on what was left.
  A timer pick is saved at once.
- Named mixes are the `named_mixes` table, each backed up as its own document
  (`users/{uid}/mixes/{id}`): `firestore.rules` evaluates at most 1,000
  expressions a request and checks every layer, so a request carries one mix.
  The `soundscape` row is backed up as the document's own fields for the same
  check.
- A named mix naming a layer the catalog no longer has becomes its theme's
  mix but keeps its name; one whose theme is gone, the main theme's. The same
  holds for the mix to open on.

## Playing and the audio session

- One `SoundscapeEngine` serves the Sounds tab, First mix and the music bed
  (`SoundscapePlayer`). Changes while playing go to it layer by layer, so they
  never restart the timer's fade. The tab's timer applies at play.
- `flutter_soloud` never sets the iOS audio session. The app sets `playback`
  while sounds play and gives it up to `soloAmbient` after.
- Android silences background audio without a foreground service: the app
  starts `forge_soundscape`'s `PlaybackService` while it is visible and stops
  it after.
- While a night records, or its state cannot be read, neither is touched: the
  session is the capture's, and the night's microphone service keeps Android's
  sound alive.

## During a night

- Start neither starts nor stops the sounds; they are played from Night
  setup's Sounds card, whose sheet is the Sounds tab nearly full height. Only
  its grabber and title band drag it closed (`GnSheetDragBand`), so the orbs
  keep their drags. Sleep mode's control shows only once sounds played while
  it was open.
- While they play, capture cuts no segments (`setSoundsMuted`, holder
  `#soundscape`): `NightSoundsHold` follows the player for the app's life, and
  `StartNight` sets the hold when a night starts with sounds already playing.
- iOS plays them quieter once a night records (play-and-record in
  measurement mode), so they play `iosNightLevel` times as loud from Start
  until the night is stopped (`SoundscapePlayer.setNightLevel`), the level
  going back before capture stops, as iOS returns the session at once and
  the stop completes only after the morning pass. A night the 14-hour limit
  ends keeps the level until the app ends it. Android plays them as mixed.
  The level is the engine's, so volumes, the mix and what is saved stay as
  mixed.
- When they played is kept for that night's log in the settings row
  `nightSounds` (`HoldNightSoundsWhilePlaying`) and stored with the night,
  cut to its times; a merged night keeps the phone's. A night keeps at most 8
  spans (`Night.maxSoundsPlayed`, the most `firestore.rules` allows); past
  that the two closest join.
- They are backed up with the night (`soundsPlayed`), left out when empty.
