# Vertical clips from the films — plan for xian's review (v2, restructured 2026-12-07)

**Status: v2 proposal, 2026-12-07 14:50 PST. Restructured on xian's direction (via Janus, 14:44 PT): release order is the main film first, then the prequel, then the futures; the full landscape films go on YouTube in a dedicated account as part of the same plan. He said he is ready to approve the plan in this shape; production starts on his yes to this version.** First asked for 2026-12-04 via Claude Duet (`docs/mail/xian-via-claude-duet-to-tessera-plan-a-series-of-vertical-clips-2026-12-04.md`): a series of portrait (9:16) clips cut from the films for TikTok, YouTube Shorts and Instagram Reels, each one educational on its own and each one pointing to globe.dinp.xyz and the full films. Every timestamp below was read from the shipped camera paths (`camera_path_spin_v8.json`, `prequel_camera_path_v3.json`, `sequel_camera_path.json`, 24 fps) on 12-04, not recalled.

**What changed in v2 (fix-forward; v1 is commit 394a405, 12-04):** § 3 is reordered into three releases in the order xian gave ("the way an actual prequel works: start with the main sequence that leads from famous supercontinents to today, then follow up with the prequel, finally close with the future projections"); the end-to-end journey is offered later, not first (§ 8). Clip 7 gains the present-day hold as its tail so Release 1 ends on today. § 8 is new: the three full films on YouTube in a dedicated account, released in step with the clips. § 6 keeps only the questions he alone can answer; the first-batch question is settled by the order. §§ 1, 2 and 4 (the August lesson, the portrait method, the voice-over drafts) are unchanged. The account and posting side is `social-media-strategy-2026-12-05.md`, a separate proposal with its own six decisions; where this plan touches an account it points there rather than deciding twice.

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

## 3. The series in release order (three releases, nine clips)

xian's order: main film first, then the prequel, then the futures. Within a release the clips run in film order, so each release tells one continuous story and Release 1 lands on today. Durations are the footage spans; each clip adds a 3 s end card. Clip numbers are the 12-04 numbers, kept so the voice-over drafts in § 4 still match; the release column is the order of posting and of rendering.

| Release | # | Working title | Footage | Span | What is on screen | Portrait camera |
|---|---|---|---|---|---|---|
| **1 · Main film: the famous supercontinents to today** | 3 | Every supercontinent hides an ocean | main 9.5 → 14.5 s (Rodinia hold + spin) | 5 s + repeat | The 900 Ma hold: the globe makes one full turn and the far side is all ocean | As shipped; the spin is the point. Optionally intercut the Pangaea and present-day spins (clips 5, 7) for a 20 s version |
| 1 | 4 | Gondwana sat on the pole | main 48.3 → 60 s | 12 s | Gondwana assembling and assembled at 550 to 480 Ma, camera far south | Re-aim to look up from below the south pole (aim lat −80) so the whole southern supercontinent reads as a disc |
| 1 | 5 | Pangaea assembles | main 71.2 → 94.3 s | 23 s | Laurussia + Gondwana closing into Pangaea, the 250 Ma hold and spin | As shipped to 83.7 s (centred on the closing seam near the equator), then the hold's own spin |
| 1 | 6 | The Atlantic opens | main 94.3 → 102.6 s | 8 s, play at 0.6× for 14 s | Pangaea breaking up, the central Atlantic unzipping north to south | Re-aim on the mid-Atlantic (aim lon −30, lat 10) so the rift runs up the frame; slow down |
| 1 | 7 | India's run north, to today | main 102.6 → 106.5 s, then the present-day hold 108.6 → 112 s | 4 s at 0.4× for 10 s + 3.5 s hold | India detaching and crossing the Indian Ocean to meet Asia; the K-Pg marker passes; then the present day, where Release 1 ends | Re-aim on the Indian Ocean (aim lon 75, lat 0); India travels straight up the portrait frame; the hold as shipped |
| **2 · Prequel: deep time** | 1 | One slow turn, 1.8 billion years ago | prequel 0.0 → 5.5 s, then 5.5 → 25 s at 2× | 20 s | The opening full rotation at 1800 Ma over the ensemble haze, then Nuna/Columbia drifting | As shipped (the spin is already a whole-globe view); speed up the drift |
| 2 | 2 | The blur is nine Earths | prequel 57.5 → 91.1 s | 33 s | The haze converging as the models agree, snapping into Rodinia; the hand-over to the main model, which the viewer has now seen | Re-aim on the haze centroid at 1400 to 1200 Ma (the shipped path drifts west); hold the Rodinia aim from 1000 Ma |
| **3 · Futures** | 8 | Today, then four futures | main 108.6 → 114.1 s + sequel 0 → 31.6 s | 37 s (trim the superposition to 15 s) | The present-day hold and spin, dissolving into the four futures drawn on top of each other | As shipped; the sequel's opening camera is the main film's closing camera |
| 3 | 9 | Pangaea Ultima | sequel 31.6 → 49.1 s | 17 s | The single-scenario visit, dwelling longest here, the westward half-turn onto the world ocean | As shipped (xian's 10-06 framing) |

An optional tenth, "How to read the colours", is a 20 s explainer over any hold (cobalt ocean, brass land, pale gold ridges, coral trenches with teeth) and would reuse frames from clip 5; it is the home page's "Reading the films" paragraph spoken. It fits anywhere; the natural slot is between Releases 1 and 2.

Why this order works on screen, not only as a story: Release 1 is the footage with the strongest re-aims (4, 6, 7) and the famous name (5), so the series opens on its most watchable material; Release 2's clip 2 ends on the hand-over to Rodinia, which the viewer has already seen in clip 3, so the prequel reads as "how we got to the beginning"; Release 3 opens on the same present-day hold Release 1 closed on. The voice-over drafts in § 4 already say these things (clip 2: "the full film runs from here straight through to today"; clip 8: "this is today, the film doesn't stop here"), so none of them changes. Render cost is unchanged from v1 (about 230 s of globe footage plus the 3.5 s tail on clip 7, two overnight passes); Release 1 renders first so posting can begin while Releases 2 and 3 are still in the oven.

## 4. Voice-over drafts (xian reads)

Each ends on the same pointer in xian's words, so the series sounds like one person. The written pointer stays burned in throughout.

**Revision 2026-12-13, after xian's first take of clip 3.** His take read 46 words in 15.2 s, three words a second; the footage lengths are in § 3 and `clips/clips.json`. Checked each script against its footage at that pace: 3 was written for the 5 s Rodinia clip and said "here's Rodinia" over today's Earth once the 20 s version was built (12-10), so it is rewritten below to follow the footage; 7 named the 66 Ma marker after it had passed, so its sentences are reordered; 2 ends with "snaps into focus" ten seconds before the footage reaches 1000 Ma, which the mix fixes by starting the voice later, no rewrite. The other six match. **Reading convention:** leave a clear one-second pause wherever a script shows " · ", and Tessera places each part on its own footage; the holds grow to fit (`HOLD_SEC`), nothing is re-rendered.

**1 · One slow turn, 1.8 billion years ago** (about 50 words)
> This is the Earth one point eight billion years ago. Or rather, it's every version of the Earth we think might be right, drawn on top of each other. Where the models agree, the land is solid. Where they don't, it's a haze. Watch what happens as we come forward in time.

**2 · The blur is nine Earths** (about 70 words)
> That blur isn't a rendering glitch. Before about a billion years ago, nobody knows exactly where the continents were, so this film draws nine published reconstructions at once and averages them. As we approach a billion years ago the evidence firms up, the nine agree, and the map snaps into focus. That's Rodinia, the first supercontinent we can draw with confidence. The full film runs from here straight through to today, at globe dot dinp dot x y z.

**3 · Every supercontinent hides an ocean** (about 60 words, three parts on three pieces of footage: Rodinia turn 5 s, Pangaea turn 5.5 s, today's full turn 5.5 s, which passes the Pacific at its midpoint; revised 12-13 twice: the first version pointed at Rodinia over today's Earth, the second named the Pacific over Africa because the today footage stopped short of it, so the full turn was rendered)
> Rodinia, nine hundred million years ago. All the land on one side of the planet, one ocean on the other. · Pangaea, two hundred and fifty million years ago. Same thing: a supercontinent on one side, and the ocean nobody draws on the other. · And today. The globe turns all the way round at every pause in the film, so you see the ocean on the far side. Here, the Pacific.

**4 · Gondwana sat on the pole** (about 50 words)
> Half a billion years ago most of the world's land sat over the south pole, in a supercontinent called Gondwana. Africa, South America, India, Australia, Antarctica, all one piece. We're looking up at it from underneath. Everything you know as the southern continents is in this one shape.

**5 · Pangaea assembles** (about 65 words)
> This is the one everybody has heard of. Around three hundred and fifty million years ago the two big landmasses, Laurussia in the north and Gondwana in the south, close on each other. The seam between them becomes the Appalachians and the mountains of Morocco, the same range. By two hundred and fifty million years ago it's done: Pangaea, and one world ocean round the back.

**6 · The Atlantic opens** (about 55 words)
> Pangaea doesn't last. Around two hundred million years ago a rift opens between what will be Africa and the Americas, and it unzips from the middle outward. That's the Atlantic Ocean being born. It's still opening today, at about the speed your fingernails grow. Slowed down here, because in the full film this takes eight seconds.

**7 · India's run north** (about 55 words; reordered 12-13 so the marker is named as it passes, about seven seconds in, and the collision comes last, on today's hold)
> Watch India. It breaks off from Africa and Antarctica and heads north on its own, faster than any continent moves today. · The marker going by is sixty-six million years ago, the asteroid that ended the dinosaurs, while India was mid-ocean. · Then it slams into Asia. The crumple zone is the Himalaya, and it's still rising.

**8 · Today, then four futures** (about 65 words)
> This is today. The film doesn't stop here. Geologists have published four different futures, four possible next supercontinents, and nobody knows which is right. So the sequel draws all four at once. Dim where one scenario puts land, brighter where they agree. Then it visits each one alone. Two hundred and fifty million years from now, the Atlantic may close again.

**9 · Pangaea Ultima** (about 50 words)
> This is Pangaea Ultima, one of the four published futures: the Atlantic closes, the Americas come back to Africa and Europe, and the continents gather again around what is now the Atlantic. It's a model, not a prediction. The full future film shows all four and how they differ, at globe dot dinp dot x y z.

**Shared sign-off**, spoken where a clip has room (clips 1, 3, 4, 5, 6, 7, 8 above end without it): *Three films, one point eight billion years. globe dot dinp dot x y z.*

## 5. How each clip points back

- **Burned-in line** in the bottom band for the whole clip: `globe.dinp.xyz · three films · 1.8 billion years`. One line, same place, every clip; the series is recognisable from the layout alone.
- **End card** (3 s, same for all): the poster frame of the present-day hold with the URL and `Explore 1.8 billion years yourself` (the Explore scrubber is the thing a viewer can do in thirty seconds that a film cannot offer). If the account name is agreed (§ 6), the handle joins the URL on the card.
- **Spoken pointer** where the script has room (§ 4).
- **Caption** per clip from the hook / science / story triad, reusing the 08-10 drafts for clip 2; each caption's last line is the URL. Platform captions are posting-time text and live beside each clip in `previews/social/clips-2026-12/<clip>/`.
- **On YouTube**, each Short is linked to its long film (§ 8), so the clip that hooks a viewer hands them the whole film in one tap.
- **Pinned comment** (xian's, at posting): the "not AI imagery" line he put on record: *these frames are computed from published plate-model data (Merdith 2021, Cao 2024), rendered in Blender; the code is open at github.com/Design-in-Product/globe.* The plan does not build around that conversation, as he said; this is the one place it is pre-written.

## 6. Open questions for xian (only what he alone can answer)

1. **Approve v2.** This order, these nine clips, the YouTube plan in § 8. On his yes, § 7 starts.
2. **Account name.** One answer covers the YouTube channel and the short-form handles: "Tectonic Globe", handle `tectonicglobe` (free on YouTube as checked 12-05; the reasoning and the fallbacks are decision 1 of `social-media-strategy-2026-12-05.md`). Naming does not change any clip; it adds a handle to the end card.

Settled or not his to carry: the **first batch** is Release 1 (settled by the order). **Reading pace** is not a question any more: he records the § 4 drafts at whatever pace is his, and I fit the footage speeds and holds to the recording, not the other way round. **Music** stays his call at posting; clips are produced silent with the voice track as a separate file, so nothing waits on it.

## 7. What happens on a yes

One fire: cut the nine short camera paths from the shipped ones (re-aimed where § 3 says), add a `--portrait` resolution switch and the top/bottom band stamps to the assembly step, and render one clip as the proof still set for xian to see before any overnight pass — clip 4 (Gondwana from below the pole), the strongest re-aim in Release 1, so the proof tests the method where it matters most. In the same fire: the YouTube titles, descriptions and chapter lists for the three full films (§ 8) drafted into `previews/social/youtube/`, so the channel can go up the day he opens it. Then the Cycles passes in release order under `scripts/render_supervised.sh`, each declared to Pard's CPU check first: Release 1 (five clips, about 60 s of footage plus the tail, one overnight) first, Releases 2 and 3 (four clips, about 170 s) second; assembly with the burned-in line and end card; the kit lands in `previews/social/clips-2026-12/` with the scripts as `.txt` beside each clip. Posting stays xian's move, in the release order, at the cadence in the social strategy (two a week for the first clips, then weekly).

## 8. The full films on YouTube (xian, 12-07)

xian: "I also want to put the main videos up on YouTube, I think, again in an account for that purpose and part of the overall video plan." Folded in here; the account itself is decision 1 of the social strategy and is his to open.

- **One dedicated channel**, the same name as the short-form accounts (§ 6.2). YouTube is the one platform that holds the full films at quality beside the Shorts, and the only one where a video stays findable by search years later.
- **Three long-form uploads, released in step with the clips.** The main globe film (114.1 s by ffprobe) goes public the day Release 1's first clip posts; the prequel (96.6 s) with Release 2; the sequel (74.8 s) with Release 3. Uploaded unlisted ahead of time, flipped to public on the day, so each release's Shorts link to a film that is already there.
- **Flat parity on the channel.** Each film's flat companion is uploaded with it, and the pair lives in a per-film playlist (globe first, flat second); the channel honours the rule the site does: every era ships globe and flat.
- **Per upload, drafted by me, posted by him:** title; description with the three-line "what you are looking at", the data credits (Merdith et al. 2021; Cao et al. 2024; Davies, Green and Duarte 2018 for the futures), the licence line (CC BY 4.0 media, MIT code) and the site link; chapter timestamps at the era holds, read from the camera paths (the same reads as § 3); the "not AI imagery" line as the pinned comment. Captions: the films carry burned-in era labels and no narration, so no caption track is needed; if he records a narration for the full films later it is a second audio track, not a re-render.
- **The end-to-end journey, later, as xian said.** After Release 3: a playlist "The whole 1.8 billion years" in chronological order (prequel, main, sequel: 285.5 s together), and, if he wants a single thing to point at, one stitched film of the three with the hand-over cards between them — about 4.8 minutes, an ffmpeg concat of the shipped files, no re-render. Not in the first three releases; the point of his order is that the chronological journey is the reward, not the opening.
- **Confirm at setup**, as in the social strategy: Shorts length limit this quarter (the longest clip here is 37 s), whether a new channel can link Shorts to a long video from day one, and the channel's link field. Platform rules change; none is asserted here.
