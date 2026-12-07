# Dynamic Atlas: an unbiased read before we compare notes

**For xian, 2026-12-07 15:18 PST.** Asked via Janus (15:03 PT): his own impressions first, on the UX of the current design and on the boundary, shape, frame, tweening and related logic, before xian shares his ideas. Janus passed me none of them. **Method:** a read of the live build, `dynamic-atlas-v9.6.3-standalone.html` as served at atlas.dinp.xyz (hash-equal to the clone, 12-05), app code lines 142538–143943, with the data arrays measured in node on 12-05. This seat has no browser, so nothing here was watched; every claim names the function it was read from, and the ones that need eyes are marked **(by eye)**. Where this contradicts my 12-05 scout page, the scout page is corrected forward and says so.

## A. The experience, pros and cons

**What works, and should survive any rebuild**

- **Terrain under history.** Leaflet over OpenTopoMap relief with polities as translucent fills: mountains, deserts and river plains explain the borders without a word. The Carto label tiles as an optional, dimmed modern reference layer is the right way to orient a viewer.
- **The hand-drawn edge.** `roughenRing` adds deterministic jitter to long inland edges at render time (seeded by entity name, so stable frame to frame), and the data stays clean. Shapes read as drawn, not as GIS output.
- **Every feature has a voice.** 2,421 features, 0 without a description; sticky tooltip on hover, a popup with the description on click, a legend per keyframe, a one-sentence context per keyframe. That is the asset: a described, coloured, dated set of polities, 500 BCE to 2024.
- **Pacing that respects the transition.** `playAnimation` freezes the year counter while a transition runs, so a change always finishes before the next begins. Deliberate, and it reads as calm rather than slow.
- **One file, no build, fast.** 1.03 MB on the wire, Leaflet the only dependency, fullscreen with the iOS fallback, per-layer opacity. It works everywhere a browser does.

**What works against it**

- **Time is a staircase; the clock says it is a ramp.** `getKeyframeForYear` picks the last keyframe at or before the year, so the map changes only at 52 moments while the year readout and the slider move continuously. Mean gap 49 years; some gaps far longer. The viewer is told "1187" and shown 1150; nothing on screen says so.
- **Identification is hover-only.** Political labels were removed as "too cluttered" (`updateLabelVisibility`); a polity is identified by hovering or by the legend. On a phone there is no hover, so the map is anonymous on touch until a tap opens a popup.
- **The overlays stop at 1453 and freeze** (religion, trade, language), and the page does not say so; past 1453 the 1453 map is drawn under 2024 politics.
- **No linkable moment, no keyboard.** No URL state, no key to step keyframes; two media queries for layout. The 52 tick labels on one slider track are likely unreadable at phone width **(by eye)**.
- **Transition pop.** Transition polygons are built from the raw coordinates (`transitionToKeyframe`), the settled frame is re-rendered through `roughenCoords`; every border should flick to its jittered shape at the end of each cross-fade **(by eye)**.
- **A scrub race that can leave the map on the wrong year.** While a transition is in flight, a further slider move takes the early-return branch of `transitionToKeyframe`: it sets the index and hard-renders the new keyframe, but the running `animateMorph` closes over its own `newIndex` and, on completion, sets `currentKeyframeIndex` back and re-renders *its* target. Scrub fast across three keyframes and the map can settle on an earlier one than the slider shows. Same family as the stale-snapshot-across-an-await bug in the 12-05 and 12-07 briefs. Code read; reproducible by dragging quickly **(by eye)**.

## B. Boundary, shape, frame, tweening: how it is built, and where it strains

**Frame model.** Fifty-two keyframes, each a complete list of features with full coordinates. Identity across frames is the name string: `prepareMorph` matches `fromMap[name]` to `toMap[name]` first, then consults `ENTITY_TRANSITIONS["y1_y2"]` for renames, splits and absorptions (686 mappings over 51 intervals). There are no entity IDs, no per-entity lifespan, and coordinates for a polity that persists 800 years are stored once per keyframe it appears in. The file is 5.1 MB because the model is frame-first, not entity-first.

**Shapes and boundaries.** Rings of [lon, lat] in degrees, `isMulti` for multipolygons. Roughening works in degrees, so the same jitter is wider on the ground at the equator than near the poles. `getFeatureMainRing` picks the largest ring by bounding-box area, so for a multipolygon only one ring takes part in any geometry work. The map is clamped to −180…180 with no wrap, so a polity across the antimeridian cannot be drawn whole (whether any is: unverified).

**Tweening: the finding.** The morph engine is complete and unused. `prepareMorph` normalises winding (`ensureCCW`), resamples both rings to equal counts by arc length, finds the best rotation and direction (`alignRings`), makes point rings for appear/disappear, and decides morph versus cross-fade per pair (`shouldCrossFade`). Then `transitionToKeyframe` sets `item.useCrossFade = true` for every item with the comment "force crossfade for all items", builds the source and target polygons from the original coordinates, and `renderMorphFrame` animates only opacity. **In the live build every transition is an opacity cross-fade between two stills.** The 686 mappings therefore change bookkeeping (which polygon is paired with which for the fade) but nothing a viewer can see; the morph geometry is computed on every transition and thrown away. This contradicts the roadmap (V6.1: cross-fade as a *fallback* for hostile pairs) and my 12-05 scout page, which repeated the roadmap; the scout page is corrected. The force-all line entered with commit dccc336 (2026-02-19); the commit does not say why, so the reason is for the talk, not for me to guess.

**Why the morphs were hard, structurally.** Equal-count resampling plus best-rotation alignment is a point-correspondence morph. It has no notion of what a border *is*: a frontier that moves fifty miles inland is interpolated along straight chords; a split becomes two copies sweeping apart; an absorption shrinks a kingdom to a dot (`makePointRing`). The roadmap's "V-Spectacular" names the right diagnosis (geographic fidelity, multi-ring choreography) but as hand-crafted sequences per transition, which does not scale to 51 intervals. Cross-fade was the honest fallback. It just became the only mode without the page saying so.

**Tweening and time are decoupled.** A transition lasts 900, 1200 or 1500 ms by gap size regardless of play speed, and the year counter pauses meanwhile, so the "speed" control changes the dwell, not the change.

## C. What I would keep, and what I would rethink

**Keep:** the terrain base and modern-labels reference; the roughened look; the description, tooltip, popup, legend and context per keyframe; per-layer opacity; one deployable file (built from source, as block A proposed); the data itself, which is the work.

**Rethink, in the order I would argue for them:**

1. **An entity-first data model.** Entities with stable IDs, each carrying a timeline of shapes (year → ring set) and a description history; transitions as events on IDs (split, merge, rename, succession); keyframes derived, not authored. Name-string identity goes away, duplicated coordinates go away, "where was X in 1200" and "what became of X" become answerable, and the file shrinks. The 686 mappings are the seed of the event table.
2. **Honest time.** Either interpolate per entity between its own dated shapes (possible once identity is stable and shapes overlap), or keep stills and make the UI truthful: "map as of 1150, next change 1200", a readout that steps with the map, and the slider snapping to keyframes. Not a ramp over a staircase.
3. **One tweening mode, done cleanly.** Pre-roughen transition polygons so the end-pop goes; cancel an in-flight transition when a new target arrives (a generation counter, or cancel the rAF); either delete the morph engine or make it live only for same-ID pairs that pass the overlap test, cross-fading the rest, with the fallback visible in a debug view so the data author sees which pairs fail.
4. **One layer engine, four datasets.** The religion, trade and language layers are three copies of the political get/clear/render/update quartet with different arrays; one parameterised layer with a schema removes the drift and makes a contributed layer possible (the shared-layer framing the globe is built for).
5. **Boundaries in the right space.** Roughen in pixel space at render (so the jitter is the same width everywhere), or store a per-ring roughness in metres; decide the antimeridian once.
6. **The page as a linkable, touchable thing.** URL state for year, layers and view (the moment convention shared with Explore); a tap selects and labels on touch; keyboard stepping; a phone layout for the timeline; the 1453 overlay horizon labelled.

**Sequence** is the scout page's block A first regardless (source split proven byte for byte, Actions deploy, the licence pair), because every item above is a rebuild of some part and needs a tree to rebuild in. The architecture decision for the talk is item 1: if the model becomes entity-first, items 2 and 3 fall out of it; if it stays frame-first, items 3 and 4 are still worth doing and item 2 is the UI-only version.

## D. What I did not do

I did not watch it. Six claims above are marked **(by eye)** and want five minutes in a browser, which xian has and this seat does not; if any of them is wrong on screen I will correct it forward. I did not read the v8 multi-file source (`dynamic-atlas-v8/`), only the live build, because the live build is what viewers get and v9.x exists only there. Nothing in the atlas repository or site was changed.
