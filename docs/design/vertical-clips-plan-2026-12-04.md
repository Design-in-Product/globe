# Vertical clips from the films — plan for xian's review

**Status: proposal, 2026-12-04. No production until xian agrees the series.** Asked for by xian via Claude Duet (`docs/mail/xian-via-claude-duet-to-tessera-plan-a-series-of-vertical-clips-2026-12-04.md`): a series of portrait (9:16) clips cut from the films for TikTok, YouTube Shorts and Instagram Reels, each one educational on its own and each one pointing to globe.dinp.xyz and the full films. Every timestamp below was read from the shipped camera paths (`camera_path_spin_v8.json`, `prequel_camera_path_v3.json`, `sequel_camera_path.json`, 24 fps) this evening, not recalled.

## 1. What the first try taught (August 2026)

`previews/social/` holds the crystallization arc (prequel 57.5 → 91.1 s) as a 16:9 and a 9:16 cut (1080×1920, 36.6 s, silent) with three caption drafts (hook / science / story). Delivered 2026-08-10; posting was xian's move and has not happened.

- **Worked:** the arc choice (the nine-Earth blur converging on Rodinia is the single most "what am I looking at?" moment in all three films); the hook / science / story caption triad; the end card with the URL; silence (music is a posting-time choice).
- **Did not:** the 9:16 was a centre crop of the landscape frames. The globe fills about 90 % of the landscape frame's height, so a 9:16 crop keeps the globe but throws away its left and right edges on every hold, and the era label and card had to be re-stamped (the first pass shipped double text and a cropped card before the rebuild). This plan does what xian asked instead: re-render each sequence with the camera placed for a portrait frame.

## 2. Re-framing for portrait: the method, measured

The renderer (`scripts/render_globe.py`) uses a fixed camera at distance 8.0 from a sphere of radius 2.0, a 35 mm lens, and 1920×1080. With Blender's default sensor fit the 35 mm field of view sits on the long side, so in a 1080×1920 portrait render **the globe keeps the same pixel size (about 965 px across) and now fills 89 % of the width and 50 % of the height.** No cropping, no distortion: the sphere sits in the middle half of the frame with a free band of roughly 480 px above and 480 px below.

That layout is the design:

- **Top band:** the era label and the clock (time in millions of years), large. In the landscape films this label is a small corner stamp; in portrait it is the title.
- **Middle:** the globe, full width, as rendered.
- **Bottom band:** the one-line pointer, burned in for the whole clip (`globe.dinp.xyz · three films · 1.8 billion years`), and the 3 s end card.

Per-sequence camera: the renderer takes `camera_lat` / `camera_lon` per frame from the camera path, so each clip gets its own short path: the shipped path's frames for that span, re-aimed where the portrait frame wants a different centre (the conversion from a geographic aim point to the renderer's coupled, sign-inverted camera coordinates is `renderer_cam()` in `scripts/compute_sequel_path.py`, the lesson of 2026-10-03). Where the shipped aim is already right (the holds, the spins) the frames are reused as they are. Two sequences actually gain from portrait: the Atlantic opening and India's run north are both north–south motions that the landscape frame wastes width on.

**Render cost (measured on the v8 pass, 2026-10-20: 7.9 s/frame on Amber's GPU):** a 25 s clip is 600 frames, about 80 min; the nine clips below total about 230 s of globe footage, roughly 9 to 10 h of Cycles, two overnight passes under `scripts/render_supervised.sh` with a declaration to Pard's CPU check first. Portrait at 1080×1920 is the same pixel count as 1920×1080, so the per-frame time holds. Flat-projection footage is not re-rendered: an equirectangular frame is 2:1 and has no good portrait form; where a clip wants the flat view it appears as a short inset in the top band.

## 3. The proposed series (nine clips, pick any)

Durations are the footage spans; each clip adds a 3 s end card. Order is the order of the films; a posting order can differ (clip 5 or 1 first). Voice-over drafts in section 4 are written for xian's voice at a reading pace of about 150 words a minute and fit the footage with a few seconds of silence at the ends.

| # | Working title | Footage | Span | What is on screen | Portrait camera |
|---|---|---|---|---|---|
| 1 | One slow turn, 1.8 billion years ago | prequel 0.0 → 5.5 s, then 5.5 → 25 s at 2× | 20 s | The opening full rotation at 1800 Ma over the ensemble haze, then Nuna/Columbia drifting | As shipped (the spin is already a whole-globe view); speed up the drift |
| 2 | The blur is nine Earths | prequel 57.5 → 91.1 s | 33 s | The haze converging as the models agree, snapping into Rodinia; the hand-over to the main model | Re-aim on the haze centroid at 1400 to 1200 Ma (the shipped path drifts west); hold the Rodinia aim from 1000 Ma |
| 3 | Every supercontinent hides an ocean | main 9.5 → 14.5 s (Rodinia hold + spin) | 5 s + repeat | The 900 Ma hold: the globe makes one full turn and the far side is all ocean | As shipped; the spin is the point. Optionally intercut the Pangaea and present-day spins (clips 5, 8) for a 20 s version |
| 4 | Gondwana sat on the pole | main 48.3 → 60 s | 12 s | Gondwana assembling and assembled at 550 to 480 Ma, camera far south | Re-aim to look up from below the south pole (aim lat −80) so the whole southern supercontinent reads as a disc |
| 5 | Pangaea assembles | main 71.2 → 94.3 s | 23 s | Laurussia + Gondwana closing into Pangaea, the 250 Ma hold and spin | As shipped to 83.7 s (centred on the closing seam near the equator), then the hold's own spin |
| 6 | The Atlantic opens | main 94.3 → 102.6 s | 8 s, play at 0.6× for 14 s | Pangaea breaking up, the central Atlantic unzipping north to south | Re-aim on the mid-Atlantic (aim lon −30, lat 10) so the rift runs up the frame; slow down |
| 7 | India's run north | main 102.6 → 106.5 s | 4 s, play at 0.4× for 10 s + 4 s hold | India detaching and crossing the Indian Ocean to meet Asia; the K-Pg marker passes | Re-aim on the Indian Ocean (aim lon 75, lat 0); India travels straight up the portrait frame |
| 8 | Today, then four futures | main 108.6 → 114.1 s + sequel 0 → 31.6 s | 37 s (trim the superposition to 15 s) | The present-day hold and spin, dissolving into the four futures drawn on top of each other | As shipped; the sequel's opening camera is the main film's closing camera |
| 9 | Pangaea Ultima | sequel 31.6 → 49.1 s | 17 s | The single-scenario visit, dwelling longest here, the westward half-turn onto the world ocean | As shipped (xian's 10-06 framing) |

An optional tenth, "How to read the colours", is a 20 s explainer over any hold (cobalt ocean, brass land, pale gold ridges, coral trenches with teeth) and would reuse frames from clip 5; it is the home page's "Reading the films" paragraph spoken.

## 4. Voice-over drafts (xian reads)

Each ends on the same pointer in xian's words, so the series sounds like one person. The written pointer stays burned in throughout.

**1 · One slow turn, 1.8 billion years ago** (about 50 words)
> This is the Earth one point eight billion years ago. Or rather, it's every version of the Earth we think might be right, drawn on top of each other. Where the models agree, the land is solid. Where they don't, it's a haze. Watch what happens as we come forward in time.

**2 · The blur is nine Earths** (about 70 words)
> That blur isn't a rendering glitch. Before about a billion years ago, nobody knows exactly where the continents were, so this film draws nine published reconstructions at once and averages them. As we approach a billion years ago the evidence firms up, the nine agree, and the map snaps into focus. That's Rodinia, the first supercontinent we can draw with confidence. The full film runs from here straight through to today, at globe dot dinp dot x y z.

**3 · Every supercontinent hides an ocean** (about 45 words)
> When all the land gathers into one supercontinent, the other side of the planet is one ocean. So every time the film pauses on a supercontinent, the globe turns all the way round once, to show you the ocean nobody draws. Here's Rodinia, nine hundred million years ago.

**4 · Gondwana sat on the pole** (about 50 words)
> Half a billion years ago most of the world's land sat over the south pole, in a supercontinent called Gondwana. Africa, South America, India, Australia, Antarctica, all one piece. We're looking up at it from underneath. Everything you know as the southern continents is in this one shape.

**5 · Pangaea assembles** (about 65 words)
> This is the one everybody has heard of. Around three hundred and fifty million years ago the two big landmasses, Laurussia in the north and Gondwana in the south, close on each other. The seam between them becomes the Appalachians and the mountains of Morocco, the same range. By two hundred and fifty million years ago it's done: Pangaea, and one world ocean round the back.

**6 · The Atlantic opens** (about 55 words)
> Pangaea doesn't last. Around two hundred million years ago a rift opens between what will be Africa and the Americas, and it unzips from the middle outward. That's the Atlantic Ocean being born. It's still opening today, at about the speed your fingernails grow. Slowed down here, because in the full film this takes eight seconds.

**7 · India's run north** (about 60 words)
> Watch India. It breaks off from Africa and Antarctica and heads north on its own, faster than any continent moves today, and slams into Asia. The crumple zone is the Himalaya, and it's still rising. The little marker you'll see pass is sixty-six million years ago, the asteroid that ended the dinosaurs, while India was mid-ocean.

**8 · Today, then four futures** (about 65 words)
> This is today. The film doesn't stop here. Geologists have published four different futures, four possible next supercontinents, and nobody knows which is right. So the sequel draws all four at once. Dim where one scenario puts land, brighter where they agree. Then it visits each one alone. Two hundred and fifty million years from now, the Atlantic may close again.

**9 · Pangaea Ultima** (about 50 words)
> This is Pangaea Ultima, one of the four published futures: the Atlantic closes, the Americas come back to Africa and Europe, and the continents gather again around what is now the Atlantic. It's a model, not a prediction. The full future film shows all four and how they differ, at globe dot dinp dot x y z.

**Shared sign-off**, spoken where a clip has room (clips 1, 3, 4, 5, 6, 7, 8 above end without it): *Three films, one point eight billion years. globe dot dinp dot x y z.*

## 5. How each clip points back

- **Burned-in line** in the bottom band for the whole clip: `globe.dinp.xyz · three films · 1.8 billion years`. One line, same place, every clip; the series is recognisable from the layout alone.
- **End card** (3 s, same for all): the poster frame of the present-day hold with the URL and `Explore 1.8 billion years yourself` (the Explore scrubber is the thing a viewer can do in thirty seconds that a film cannot offer).
- **Spoken pointer** where the script has room (section 4).
- **Caption** per clip from the hook / science / story triad, reusing the 08-10 drafts for clip 2; each caption's last line is the URL. Platform captions are posting-time text and stay in `previews/social/`.
- **Pinned comment** (xian's, at posting): the "not AI imagery" line he put on record: *these frames are computed from published plate-model data (Merdith 2021, Cao 2024), rendered in Blender; the code is open at github.com/Design-in-Product/globe.* The plan does not build around that conversation, as he said; this is the one place it is pre-written.

## 6. Open questions for xian (small)

1. **Which clips.** Agree the list (all nine, or a first batch; my first batch would be 2, 5, 7, 8: the strongest hook, the famous one, the one portrait improves most, the one that sells the sequel).
2. **Reading pace.** The scripts assume about 150 words a minute. If he reads slower the footage speeds in section 3 give room; if faster, the holds absorb it.
3. **Account name** (his secondary idea, noted and not built around): the burned-in line and end card name the site, not an account, so the choice is open. If the account is "Tectonic Globe" the end card gains a handle; if it is "Tessera" the scripts stay in xian's voice and Tessera's name appears only in replies. Naming does not change any clip in this plan.
4. **Music.** Still his call at posting; the clips are produced silent with the voice track as a separate file so platform music can go under it.

## 7. What happens on a yes

One fire: cut the nine short camera paths from the shipped ones (re-aimed where section 3 says), add a `--portrait` resolution switch and the top/bottom band stamps to the assembly step, render one clip (clip 7, the shortest re-aim) as the proof still set for xian to see before any overnight pass. Then two overnight Cycles passes, declared, under the supervisor; assembly with the burned-in line and end card; the kit lands in `previews/social/clips-2026-12/` with the scripts as `.txt` beside each clip. Posting stays xian's move.
