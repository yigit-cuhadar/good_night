# GoodNight design decisions

What was offered and picked in each design batch, one row per batch; a pick
a later row replaces leaves the row. Looks live in `studio.html`; rules that
bind behaviour are in `SPEC.md` › Design and Feature notes. Read this only
when a design question touches an earlier pick. A canvas is a file in
`design/canvas/`.

| Topic | Picks | Canvas |
|---|---|---|
| Direction | Look B, Night Garden: deep indigo ground, warm amber accent, rounded cards and pill buttons; the mascot is Puff, a cloud sheep, redrawn as P2 Kuzu (wool body, cream lamb face); the living scene is Night Garden's hills, moon and fireflies through dusk, night, dawn and day | `design/canvas/direction.html` |
| Journal | J1 A: a month's nights as rows in one card, a small score ring and a Manual chip; J2 A: one continuous list, newest first, each month label with its average score and length; J3 A: + in the top bar opens a sheet with the wake day and Bed and Wake wheels, errors as a red line under the field and a disabled button (J3e); J4 both: a manual night's row opens the same sheet as Edit night with Save and a red Delete night, and swiping the row left shows Delete; both ask with one Dialog, no Undo; J5 A: the wake day is picked on one wheel of the past year's days in a second sheet | `design/canvas/journal.html` |
| Tracked night | N1 B: Night setup is a full page with the placement drawing, the charger nudge (N1c: asked, never required) and Start; N2 C: Sleep mode is the dim night scene with the clock; N2h B: a pill filled by holding ends the night, and N2s: while held the moon sets and the sun rises, letting go rolls it back; N3 C: check-in opens at once on the dawn scene; N3s: a session under 20 minutes asks with a Dialog to discard; N4 B: mood on a slider (MoodSlider) with Puff changing; N5a B: an interrupted night has no score; N5b A: a low-signal night gets a partial score; N5c B: How we measure is a three-point sheet | `design/canvas/tracked_night.html` |
