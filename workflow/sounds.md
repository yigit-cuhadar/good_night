# Sounds

How the Soundscapes library is made: the layers in
`assets/sounds/manifest.json` and their files beside it. Feature notes ›
Soundscapes in `SPEC.md` says what the library holds and why; this file
is how a batch is made.

## Before generating

- The ElevenLabs key is `ELEVENLABS_API_KEY` (the forge's `tools/secret.sh
  get`). Without a paid plan, stop: commercial use needs one.
- Read the plan's current terms first and note in `SPEC.md` (Decisions)
  whether the rights to what is generated outlast the plan. Generate
  nothing until that is written down.
- A call makes at most 30 seconds and costs 40 credits a second. A loop
  layer is two or three takes of 30 s; a scatter layer is its shots of
  2 to 8 s. Count the credits of the batch before it starts and keep the
  count under the plan's month.

## Prompts

One prompt per layer, the same for each of its takes, so the takes
differ only by the seed. Every prompt ends with: "Mono-friendly, steady,
no sudden peaks, no music unless asked, no voices." Loops ask for a
continuous texture with nothing that starts or ends within the clip.

| Layer | Kind | Prompt |
|---|---|---|
| `light_rain` | loop | Gentle steady rain on leaves and a window, soft patter, close, calm night |
| `heavy_rain` | loop | Heavy steady downpour on a roof, dense and even, no thunder |
| `wind` | loop | Soft wind through trees at night, slow gusts, no whistling |
| `thunder` | scatter, 12+ | A single distant thunder roll, low rumble fading out, nothing after |
| `fireplace` | loop | Crackling fireplace close by, small pops, warm and even |
| `ocean` | loop | Slow ocean waves on a sandy beach at night, wide, unhurried |
| `stream` | loop | Small forest stream over stones, gentle trickle, steady |
| `night_forest` | loop | Summer night forest, crickets and soft insects, distant and even, no birds |
| `owl` | scatter, 4+ | One owl hooting twice in a distant forest at night, then silence |
| `fan` | loop | Electric fan on low in a bedroom, steady hum and airflow |
| `soft_piano` | loop | Slow soft solo piano, sparse notes, felt piano, sustained, in F major, no melody that resolves |
| `ambient_pad` | loop | Warm ambient synth pad, slow swells, Fmaj9 to Am7, no rhythm |
| `kalimba` | loop | Gentle kalimba, sparse slow notes, pentatonic, soft reverb, no rhythm section |

White, pink and brown noise are not generated: `tools/synth_sounds.py
white_noise pink_noise brown_noise` makes them, and they are the v1
layers.

## Generating

- Loops: the sound-effects call with `loop: true`, `duration_seconds:
  30` and `prompt_influence` about 0.5; generate one take more than
  needed and keep the best.
- Shots: `loop: false`, the shortest duration the sound fits in.
- Ask for the highest-quality output the plan gives; keep every raw file
  outside the repo, named `<layer>_<n>_raw`.

## Finishing

Each file, in this order:

1. Mono, 22.05 kHz for noise-like layers (rain, wind, fan, ocean,
   stream, fireplace, forest) and 44.1 kHz for the melodic ones.
2. Trim: loops to a whole number of samples that joins seamlessly (the
   end flows into the start without a click: check the last and first
   20 ms by ear and by the waveform; a take that does not join is
   regenerated, not faded). Shots: cut silence before the attack, end
   on a 50 ms fade to zero.
3. Loudness: loops at −24 dBFS RMS with peaks under −3 dBFS; shots
   peaking at −6 dBFS. The level is the layer's at volume 1; the theme's
   volumes do the balancing.
4. Encode to FLAC (or OGG): never MP3 or AAC, which pad their ends and
   break a gapless loop. On macOS: `afconvert -f flac -d flac in.wav
   out.flac`.
5. Name it `assets/sounds/<layer>_<n>.flac`, numbered from 1.

`tools/synth_sounds.py` does steps 1 to 5 for the synthesized layers;
its loudness and encoding code is the reference for generated ones.

## The manifest

`assets/sounds/manifest.json` holds `layers` and `themes`:

- A loop layer: `{"id", "name", "takes": [paths]}`, two or three takes;
  the engine crossfades between them at random.
- A scatter layer: `{"id", "name", "shots": [paths], "minGapSeconds",
  "maxGapSeconds"}`; it never plays the same shot twice running.
- A theme: `{"id", "name", "layers": {"<layer>": volume}, "others":
  [layer ids]}`: the ring it opens with and the layers it offers
  besides.

An id never changes once released: saved mixes name layers by id, and
a mix naming an unknown layer falls back to its theme. A replaced layer
keeps its id and swaps its files.

## Checking

- `flutter test test/features/soundscape` (the manifest parses and every
  path in it exists).
- Listen to each theme in the Sounds tab on the iPhone at the bed's
  volume: no layer jumps out, no seam is heard over five minutes, no shot
  repeats back to back.
- Remove the stand-in note from `SPEC.md` (Open › An agent can do now)
  for every layer replaced.
